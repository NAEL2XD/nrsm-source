--[[local e = false

function onCreate()
    e = playsAsBF()
end

function goodNoteHit(i, d)
    if e then
        setProperty('playerStrums.members['..d..'].resetAnim', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold') and 0.3 or 0.15)
    else
        setProperty('opponentStrums.members['..d..'].resetAnim', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold') and 0.3 or 0.15)
    end
end]]

function onUpdate(elapsed)
    runHaxeCode([[
        game.notes.forEach(function(daNote:Note) {
            if(!daNote.blockHit && !daNote.ignoreNote && !game.cpuControlled && daNote.canBeHit) {
                if(daNote.isSustainNote) {
                    if(daNote.canBeHit) {
                        game.goodNoteHit(daNote);
                    }
                } else if(daNote.strumTime <= Conductor.songPosition || daNote.isSustainNote) {
                    game.goodNoteHit(daNote);
                }
            }
        });
    ]])
end