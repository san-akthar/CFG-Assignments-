# Anime Finder CFG Assignment 2 Sania Akthar
# API: Jikan (https://jikan.moe/)
# I used the above API to create an anime finder, you can get information on anime by entering the name or enter 'random' to get a reccomendation 
# No API key needed

# External module:
# requests is used to get data from the API
# Install it by running: pip install requests

import requests
import random


# Function to get anime data
def get_anime(name):
    url = "https://api.jikan.moe/v4/anime?q=" + name + "&limit=1"
    response = requests.get(url)
    data = response.json()

    if data["data"]:
        return data["data"][0]
    else:
        return None


# Function to create recommendation
def get_recommendation(score):
    if score is None:
        return "No rating available :("
    elif score >= 8:
        return "Very good anime! :)"
    else:
        return "Seems okay to watch :|"


# Main program
def main():
    results = []  # list to store output

    print("Anime Finder")
    user_input = input("Enter an anime name or type 'random': ")

    # Boolean 
    is_random = user_input.lower() == "random"

    if is_random:
        random_id = random.randint(1, 200)
        url = "https://api.jikan.moe/v4/anime/" + str(random_id)
        response = requests.get(url)
        anime = response.json()["data"]
    else:
        anime = get_anime(user_input)

    # If anime found
    if anime:
        title = anime["title"]

        # String slicing (shorten title)
        short_title = title[:20]

        score = anime["score"]
        episodes = anime["episodes"]

        # Store genres in a list
        genres = []
        for g in anime["genres"]:
            genres.append(g["name"])

        # Get recommendation
        message = get_recommendation(score)

        # Build output string
        output = "Title: " + short_title + "\n"
        output += "Score: " + str(score) + "\n"
        output += "Episodes: " + str(episodes) + "\n"
        output += "Genres: "

        # Loop through genres
        for genre in genres:
            output += genre + ", "

        output += "\nRecommendation: " + message

        print("\n" + output)

        results.append(output)

    else:
        print("Anime not found")

    # Save to file
    file = open("anime_results.txt", "w")
    for item in results:
        file.write(item + "\n")
    file.close()

    print("\nSaved to anime_results.txt")


# Run program
main()
