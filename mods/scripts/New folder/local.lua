function onCreatePost()
    require('mods.scripts.ShaderHandler')
    initShaderHandler()
    initLuaShader('skew')
    addShaderOnCamera('camGame',  'skew')
    addShaderOnCamera('camHUD',   'skew')
    addShaderOnCamera('camOther', 'skew')

    setShaderValue('skew', 'skewAmount', 0.5)
end