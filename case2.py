# Написать тестовую программу, которая демонстрирует работу методов базового и производного классов.


class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print(f"{self.name} издает звук")


class Dog(Animal):
    def __init__(self, name, breed):
        super().__init__(name)
        self.breed = breed

    def speak(self):
        print(f"{self.name} говорит: Гав!")

    def show_breed(self):
        print(f"Порода: {self.breed}")


animal = Animal("Животное")
animal.speak()
print()
dog = Dog("Шарик", "Овчарка")
dog.speak()
dog.show_breed()
