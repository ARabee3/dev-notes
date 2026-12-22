// All of the promises must be resolved so the Promise.all() works if one rejected it is an error.

let names = ["ARabee3", "abdulazimRabie", "GergesYoussef-hub"];
let requests = names.map((name) =>
  fetch(`https://api.github.com/users/${name}`),
);

Promise.all(requests)
  .then((responses) => {
    for (let response of responses) {
      console.log(`${response.url} : ${response.status}`);
    }
    return responses;
  })
  .then((responses) => Promise.all(responses.map((r) => r.json())))
  .then((users) => users.forEach((user) => console.log(user.name)));
