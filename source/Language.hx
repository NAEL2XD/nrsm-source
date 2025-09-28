package;

class Language {
    static var storage:String = "";

    public static function getStringLang(name:String, ?args:Array<String>):String {
        if (storage == "") {
            storage = File.getContent('assets/data/lang/${ClientPrefs.language.toLowerCase()}.txt');
        }

        for (ln in storage.split("\n")) {
            ln = ln.split("//")[0];

            if (ln.startsWith(name)) {
                ln = ln.substr(name.length+1, ln.length).replace("\\n", "\n");
                var splits:Array<String> = ln.split("{}");
                var ret:String = splits[0];

                if (splits.length != 1) {
                    ret = "";
                    var i:Int = 0;
                    for (spl in splits) {
                        ret += '${spl}${args[i]}';
                        i++;
                    }
                }

                return ret;
            }
        }

        return "";
    }
}