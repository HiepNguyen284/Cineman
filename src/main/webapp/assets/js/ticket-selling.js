function selectMovie(card) {
    const movieId = card.getAttribute("data-id");
    const movieTitle = card.getAttribute("data-title");
    const movieGenre = card.getAttribute("data-genre");
    const movieDuration = card.getAttribute("data-duration");

    document.getElementById("movieId").value = movieId;
    document.getElementById("movieTitle").value = movieTitle;
    document.getElementById("movieGenre").value = movieGenre;
    document.getElementById("movieDuration").value = movieDuration;

    document.getElementById("selectedMovieText").innerText =
        movieTitle + " (" + movieDuration + " phút)";

    document.getElementById("nextBtn").disabled = false;

    document.querySelectorAll(".movie-card").forEach((card) => {
        card.classList.remove("selected");
    });
    event.target.closest(".movie-card").classList.add("selected");
}