const charactersView = document.getElementById('characters-view');
const profileView = document.getElementById('character-profile');
let indice = 0;
document.getElementById('ano').textContent = new Date().getFullYear();

const iconChara = {
  1: 'https://limbuscompany.wiki.gg/images/Yi_Sang_Icon.png',
  2: 'https://limbuscompany.wiki.gg/images/Faust_Icon.png?e73afa=&format=original',
  3: 'https://limbuscompany.wiki.gg/images/Don_Quixote_Icon.png',
  4: 'https://limbuscompany.wiki.gg/images/Ryoshu_Icon.png',
  5: 'https://limbuscompany.wiki.gg/images/Meursault_Icon.png',
  6: 'https://limbuscompany.wiki.gg/images/Hong_Lu_Icon.png',
  7: 'https://limbuscompany.wiki.gg/images/Heathcliff_Icon.png',
  8: 'https://limbuscompany.wiki.gg/images/Ishmael_Icon.png',
  9: 'https://limbuscompany.wiki.gg/images/Rodion_Icon.png',
  10: 'https://limbuscompany.wiki.gg/images/Sinclair_Icon.png',
  11: 'https://limbuscompany.wiki.gg/images/Outis_Icon.png',
  12: 'https://limbuscompany.wiki.gg/images/Gregor_Icon.png',
  13: 'https://limbuscompany.wiki.gg/images/thumb/DanteArt.png/800px-DanteArt.png?bc4a14'
}

function initCarousel() {
  const anterior = document.getElementById('carousel-prev');
  const proximo = document.getElementById('carousel-next');
  const slides = document.querySelectorAll('.carousel-slide');
  const carrosel = document.querySelector('.carousel-track');

  function goTo(i) {
    indice = (i + slides.length) % slides.length;
    carrosel.style.transform = `translateX(-${indice * 100}%)`;
  }

  anterior.addEventListener('click', () => goTo(indice - 1));
  proximo.addEventListener('click', () => goTo(indice + 1));
}

function troca(id) {
  charactersView.hidden = true
  profileView.hidden = false
  profileView.scrollIntoView({
    behavior: 'smooth'
  })
  carregaPersonagem(id)
}

function carregaPersonagem(num) {
  if (num == 13) {
    let data = {
      id: 10,
      nome: 'Dante',
      titulo: 'A Divina Comédia',
      descricaoLivro: 'A Divina Comédia é um poema épico escrito por Dante Alighieri no início do século XIV, considerado uma das maiores obras da literatura mundial. Nela, o próprio Dante, perdido numa floresta escura no meio da vida, é guiado pelo poeta romano Virgílio através dos três reinos do além: o Inferno, o Purgatório e o Paraíso. No Inferno, ele atravessa nove círculos, cada um reservado a um tipo de pecado, e vê de perto o destino de quem se desviou do caminho.',
      descricaoJogo: 'O gerente amnésico do time LCB da Limbus Company. É ele (seu personagem) quem conduz os Pecadores pelos distritos da Cidade em busca dos galhos dourados, guiado por Vergílius, referência direta ao guia da obra original. Assim como no poema, a viagem pelo inferno é também uma travessia pessoal: quanto mais fundo ele vai, mais precisa encarar o que cada pecado revela'
    }
    renderizador(data)
    return
  }
  fetch(`/personagens/sinner/${num}`, {
    method: 'get',
    headers: {
      "Content-Type": "application/json"
    }
  }).then(res => {
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    res.json().then(data => {
      
      renderizador(data)
    });
  }).catch(function (erro) {
    console.log(erro);
  })
}

function renderizador(data) {
  if (data.nome != 'Dante') {
  document.getElementById('character-profile').style.backgroundImage = `url('${iconChara[data.id]}')` 
  } else{
    document.getElementById('character-profile').style.backgroundImage = ''
  }

  if (data.nome == 'Dante') {
    document.getElementById('char-num').innerHTML = `Gerente`
  } else {
    document.getElementById('char-num').textContent = `Pecador #${data.id == 12 ? '13' : data.id}`
  }

  document.getElementById('char-name').textContent = `${data.nome}`
  
  
  document.getElementById('char-img').src = `assets/Sinners/Sin${data.id}.webp`
  if (data.nome == 'Dante') {
    document.getElementById('char-img').src = `assets/Sinners/gen.webp`
  }

  document.getElementById('char-desc').textContent = data.descricaoLivro
  document.getElementById('char-game').textContent = data.descricaoJogo
  document.getElementById('char-book').textContent = `Livro: ${data.titulo}`
}

function fecharPersonagem() {
  profileView.hidden = true
  charactersView.hidden = false
  charactersView.scrollIntoView({ behavior: 'smooth' })
}

function livroNotas() {
  let aux = 0 
  fetch(`/livros/${aux}`, {
    method: "GET",
    headers: {
      "Content-Type": "application/json"
    }
  }).then(res => {
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    res.json().then(data => {
      let bookCard = `
      <span id="books-title">Acervo</span>
      <div class="archive">`
      for (let i = 0; i < data.length; i++) {
        bookCard +=`
        <div class="books-card">
          <img class="cover" src="${data[i].urlCapa}">
          <span class="book-title">
            ${data[i].titulo}
          </span>
        </div>
        `
      }
      bookCard += `</div>`
      document.getElementById('books-view').innerHTML = bookCard;
    })
  })
};