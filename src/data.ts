export type Animal = {
  id: string; tag: string; name: string; lot: string; location: string;
  category: string; breed: string; sex: 'Fêmea' | 'Macho'; weight: number | null;
  birth: string; status: 'Ativo' | 'Prenha' | 'Em tratamento' | 'Descarte';
};
export type Lot = { id: string; name: string; purpose: string; heads: number; location: string; date: string };
export type Activity = { id: string; title: string; kind: string; date: string; lot: string; status: string; description: string };

export const seedAnimals: Animal[] = [
  { id:'a1',tag:'019',name:'Estrela',lot:'Vacas Multíparas',location:'Pasto Santa Rita',category:'Matriz',breed:'Nelore',sex:'Fêmea',weight:486,birth:'2020-08-12',status:'Prenha' },
  { id:'a2',tag:'023',name:'Lua',lot:'Vacas Multíparas',location:'Pasto Santa Rita',category:'Matriz',breed:'Nelore',sex:'Fêmea',weight:452,birth:'2019-11-04',status:'Ativo' },
  { id:'a3',tag:'046',name:'Brinco 046',lot:'Novilhas safra 26',location:'Pasto Ipê',category:'Novilha',breed:'Angus x Nelore',sex:'Fêmea',weight:318,birth:'2024-03-09',status:'Ativo' },
  { id:'a4',tag:'078',name:'Brinco 078',lot:'Novilhas safra 26',location:'Pasto Ipê',category:'Novilha',breed:'Nelore',sex:'Fêmea',weight:301,birth:'2024-05-21',status:'Em tratamento' },
  { id:'a5',tag:'087',name:'Trovão',lot:'Recria 2026',location:'Pasto Cedro',category:'Garrote',breed:'Nelore',sex:'Macho',weight:352,birth:'2023-09-14',status:'Ativo' },
  { id:'a6',tag:'096',name:'Brinco 096',lot:'Bezerros mamando',location:'Pasto Baixio',category:'Bezerro',breed:'Nelore',sex:'Macho',weight:118,birth:'2025-11-02',status:'Ativo' },
  { id:'a7',tag:'155',name:'Morena',lot:'Vacas Primíparas',location:'Pasto Santa Rita',category:'Matriz',breed:'Nelore',sex:'Fêmea',weight:414,birth:'2021-01-27',status:'Prenha' },
  { id:'a8',tag:'174',name:'Brinco 174',lot:'Engorda',location:'Pasto Cedro',category:'Boi',breed:'Angus x Nelore',sex:'Macho',weight:498,birth:'2022-07-11',status:'Ativo' },
];
export const seedLots: Lot[] = [
  { id:'l1',name:'Vacas Multíparas',purpose:'Matrizes',heads:2,location:'Pasto Santa Rita',date:'2025-07-20' },
  { id:'l2',name:'Novilhas safra 26',purpose:'Recria',heads:2,location:'Pasto Ipê',date:'2026-07-27' },
  { id:'l3',name:'Recria 2026',purpose:'Recria',heads:2,location:'Pasto Cedro',date:'2026-03-09' },
  { id:'l4',name:'Bezerros mamando',purpose:'Cria',heads:1,location:'Pasto Baixio',date:'2026-07-24' },
];
export const seedActivities: Activity[] = [
  { id:'e1',title:'Pesagem do lote',kind:'Pesagem',date:'2026-11-25',lot:'Novilhas safra 26',status:'Planejada',description:'Acompanhar o ganho de peso do lote.' },
  { id:'e2',title:'Revisão sanitária',kind:'Sanidade',date:'2026-11-27',lot:'Vacas Multíparas',status:'Planejada',description:'Avaliação de rotina com responsável técnico.' },
  { id:'e3',title:'Diagnóstico reprodutivo',kind:'Reprodução',date:'2026-11-30',lot:'Vacas Primíparas',status:'Planejada',description:'Registrar resultado por animal.' },
];
