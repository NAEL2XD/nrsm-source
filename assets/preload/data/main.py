import pyperclip

bannedLetters:list[str] = ["a", "b"]

while 1:
    i:str = input("")
    for letter in bannedLetters: i = i.replace(letter, "")
    pyperclip.copy(i)