# Базовый класс
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        return f"{self.name} издаёт звук."


# Производный класс
class Dog(Animal):
    def __init__(self, name, breed):
        super().__init__(name)
        self.breed = breed

    def speak(self):
        return f"{self.name}, породы {self.breed}, лает."

    def fetch(self):
        return f"{self.name} приносит палку."


def main():
    generic_animal = Animal("Животное")
    dog = Dog("Шарик", "овчарка")

    # Демонстрация методов базового класса
    print(generic_animal.speak())  # → Животное издаёт звук.

    # Демонстрация переопределённого метода и собственного метода производного класса
    print(dog.speak())             # → Шарик, породы овчарка, лает.
    print(dog.fetch())             # → Шарик приносит палку.


if __name__ == "__main__":
    main()
