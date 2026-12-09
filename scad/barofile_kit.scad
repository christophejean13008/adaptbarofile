// =====================================================================
//  KIT « BARRES » — matériel 3D inspiré de la démarche Barofile®
//  (R. Santacru). Fabrication personnelle pour la classe / le RASED.
//  OpenSCAD 2021+ — choisir la pièce avec la variable « part »
//  ex. : openscad -D 'part="barre"' -D n=7 -o barre_7.stl barofile_kit.scad
// =====================================================================

/* [Pièce] */
part = "barre";       // voir la liste en bas du fichier
n    = 5;             // longueur (barres), valeur (constellations), dénominateur (fractions)
mot  = "DÉBUT";       // texte des étiquettes
jeton_type = "galette";

/* [Dimensions générales] */
u      = 20;          // unité (mm) : 1 cube = 1 case = 20 mm
jeu    = 0.4;         // retrait sur chaque pièce mobile
canal_jeu = 0.8;      // jeu dans les rainures des plateaux
h_barre = 8;          // épaisseur des barres
aimants = true;       // logements d'aimants sous les barres
mag_d  = 8.4;         // aimant néodyme Ø8 (mettre 10.4 pour Ø10)
mag_h  = 2.2;         // profondeur du logement (aimant 2 mm)
fontB  = "Liberation Sans:style=Bold";
$fn = 48;

// ---------------------------------------------------------------------
//  Outils
// ---------------------------------------------------------------------
module chbox(x, y, z, c = 0.8) {          // pavé chanfreiné
    hull() {
        translate([c, c, 0]) cube([x - 2*c, y - 2*c, z]);
        translate([0, 0, c]) cube([x, y, z - 2*c]);
    }
}
module chplate(x, y, z, c = 0.8) {        // chanfrein en haut seulement
    hull() {
        cube([x, y, z - c]);
        translate([c, c, 0]) cube([x - 2*c, y - 2*c, z]);
    }
}
module txt(t, s = 6, h = 1, hal = "center", val = "center")
    linear_extrude(h) text(t, size = s, font = fontB, halign = hal, valign = val);

// ---------------------------------------------------------------------
//  Pictogrammes 2D (≈ 16 mm de large, centrés)
// ---------------------------------------------------------------------
module ico_galette() {
    difference() { circle(8); circle(7); }
    intersection() {
        circle(6.2);
        union() for (a = [45, -45]) rotate(a) for (k = [-2:2]) translate([k*3, 0]) square([0.9, 16], center = true);
    }
}
module star(r1 = 5.6, r2 = 2.4, k = 5)
    polygon([for (i = [0:2*k-1]) let(r = (i % 2 == 0) ? r1 : r2, a = 90 + i*180/k) [r*cos(a), r*sin(a)]]);
module ico_piece() { difference() { circle(8); circle(7); } star(); }
module ico_bonbon() {
    circle(4.6);
    for (s = [-1, 1]) polygon([[s*3.8, 0], [s*8, 3.8], [s*8, -3.8]]);
}
module ico_tigre() {
    difference() { circle(8); circle(7); }
    intersection() { circle(6.6); for (k = [-2:2]) translate([k*2.8, 0]) rotate(18) square([1.1, 16], center = true); }
}
module ico_panda() {
    for (s = [-1, 1]) { translate([s*5.2, 5.4]) circle(2.2); translate([s*2.6, 0.8]) rotate(s*30) scale([0.9, 1.4]) circle(1.8); }
    translate([0, -3]) scale([1.3, 0.9]) circle(1.3);
    difference() { circle(8); circle(7); }
}
module ico_croco() {
    difference() { circle(8); circle(7); }
    intersection() {
        circle(6.6);
        union() {
            translate([-7, 1]) square([14, 1]);
            translate([-7, -2]) square([14, 1]);
            for (k = [-3:3]) translate([k*2, -1]) polygon([[-0.85, -0.3], [0.85, -0.3], [0, 2.3]]);
        }
    }
}
module ico_passager() {
    translate([0, 3.6]) circle(2.6);
    intersection() { translate([0, -6.5]) circle(6); translate([-8, -8]) square([16, 8.6]); }
}
module ico_pirate() {
    polygon([[-7.5, 0], [7.5, 0], [4.5, 3.4], [0, 5.6], [-4.5, 3.4]]);
    translate([0, -4]) circle(3.4);
    translate([-7.5, -0.9]) square([15, 0.9]);
}
module ico_maison() {
    polygon([[-7, -7], [7, -7], [7, 1], [0, 7.5], [-7, 1]]);
    translate([3.2, 3.6]) square([2.2, 4]);
}
module ico_sapin() {
    for (k = [0:2]) translate([0, -3 + k*3.6]) polygon([[-6 + k*1.6, 0], [6 - k*1.6, 0], [0, 5.5 - k*0.6]]);
    translate([-1, -7]) square([2, 4.2]);
}
module ico_bus() {
    difference() { translate([-8, -4]) offset(r = 1) square([16, 8]); for (k = [0:3]) translate([-6.5 + k*3.6, 0.6]) square([2.6, 2.4]); }
    for (s = [-1, 1]) translate([s*4.6, -5]) circle(1.8);
}
module ico_lievre() {
    translate([0, -2.5]) scale([1.4, 1]) circle(4.2);
    translate([3.8, 1.6]) circle(2.6);
    for (a = [10, 30]) translate([3.4, 3.4]) rotate(a) translate([-0.9, 0]) scale([0.45, 1.5]) circle(3);
}
module ico_tortue() {
    intersection() { translate([0, -3]) scale([1.5, 1]) circle(6); translate([-10, -3]) square([20, 10]); }
    translate([8.4, -1.6]) circle(2);
    for (x = [-5, 4]) translate([x, -4.6]) square([2.2, 2.2], center = true);
}
module ico_coffre() {
    difference() { translate([-8, -6]) square([16, 10]); translate([-1, -2.4]) square([2, 3]); }
    translate([-8, 4.6]) square([16, 3]);
}
module ico_interro() { text("?", size = 12, font = fontB, halign = "center", valign = "center"); }
module ico(t) {
    if (t == "galette") ico_galette();
    else if (t == "piece") ico_piece();
    else if (t == "bonbon") ico_bonbon();
    else if (t == "tigre") ico_tigre();
    else if (t == "panda") ico_panda();
    else if (t == "croco") ico_croco();
    else if (t == "passager") ico_passager();
    else if (t == "pirate") ico_pirate();
    else if (t == "maison") ico_maison();
    else if (t == "sapin") ico_sapin();
    else if (t == "bus") ico_bus();
    else if (t == "lievre") ico_lievre();
    else if (t == "tortue") ico_tortue();
    else if (t == "coffre") ico_coffre();
    else if (t == "?") ico_interro();
}

// ---------------------------------------------------------------------
//  1. Barres segmentées (niveau 2) — rainures tactiles entre les unités
// ---------------------------------------------------------------------
function mag_pos(k) = (k == 1) ? [0] : (k == 2) ? [0, 1] : (k <= 4) ? [0, k - 1] : [0, floor((k - 1)/2), k - 1];
module barre(k = n) {
    L = k*u - jeu; W = u - jeu;
    difference() {
        chbox(L, W, h_barre, 0.8);
        for (i = [1:1:k - 1]) {
            translate([i*L/k, W/2, h_barre]) rotate([0, 45, 0]) cube([1.6, W + 2, 1.6], center = true);     // dessus
            for (y = [0, W]) translate([i*L/k, y, h_barre/2]) rotate([0, 0, 45]) cube([1.4, 1.4, h_barre + 2], center = true); // côtés
        }
        if (aimants) for (i = mag_pos(k)) translate([(i + 0.5)*L/k, W/2, -0.01]) cylinder(d = mag_d, h = mag_h);
    }
}

// ---------------------------------------------------------------------
//  2. Barres évidées (niveau 3) — cadre seul
// ---------------------------------------------------------------------
module barre_evidee(k = n) {
    L = k*u - jeu; W = u - jeu; e = 2.6;
    difference() { chbox(L, W, 5, 0.6); translate([e, e, -1]) cube([L - 2*e, W - 2*e, 10]); }
}

// ---------------------------------------------------------------------
//  3. Cube unité emboîtable (niveau 1 « cubes ») — s'empile en tour/barre
// ---------------------------------------------------------------------
module cube_unite() {
    s = u - jeu;
    difference() {
        union() {
            chbox(s, s, s, 0.8);
            translate([s/2, s/2, s - 0.01]) cylinder(d1 = 7.4, d2 = 6.8, h = 3);
        }
        translate([s/2, s/2, -0.01]) cylinder(d = 7.9, h = 3.6);
    }
}
module lot_cubes(k = 10) for (i = [0:k - 1]) translate([(i % 5)*(u + 4), floor(i/5)*(u + 4), 0]) cube_unite();

// ---------------------------------------------------------------------
//  4. Jetons des histoires (Ø 17 mm, tiennent dans une case de 20)
// ---------------------------------------------------------------------
module jeton(t = jeton_type) {
    if (t == "bonbon") {
        linear_extrude(3) offset(r = 0.6) ico_bonbon();
        translate([0, 0, 3]) linear_extrude(1) difference() { circle(3.6); circle(2.6); }
    } else {
        cylinder(d = 17, h = 3);
        translate([0, 0, 3 - 0.01]) linear_extrude(1) intersection() { circle(8.5); scale(0.98) ico(t); }
    }
}
module lot_jetons(t = jeton_type, k = 10) for (i = [0:k - 1]) translate([(i % 5)*22, floor(i/5)*22, 0]) jeton(t);

// ---------------------------------------------------------------------
//  5. Étiquettes « mots-clés » (44 × 16 mm) — se rangent dans les plateaux
// ---------------------------------------------------------------------
module etiquette(t = mot) {
    s = (len(t) <= 5) ? 6.5 : (len(t) <= 7) ? 5.6 : 4.6;
    chbox(44, 16, 3, 0.6);
    translate([22, 8, 2.99]) txt(t, s, 1);
}

// ---------------------------------------------------------------------
//  6. Plateaux de schéma (2 rainures de 10 unités + logements d'étiquettes)
// ---------------------------------------------------------------------
pl_m = 4; pl_ep = 6; pl_fond = 2;
pl_cw = u + canal_jeu;               // largeur rainure
pl_cl = 10*u + canal_jeu;            // longueur rainure
pl_W  = pl_cl + 2*pl_m;              // 208.8
pl_tp = [44.6, 16.6];                // logement étiquette
module plateau(titre = "TRANSFORMATION", icos = ["maison", "sapin", "maison"], phrase = "") {
    yB  = pl_m + pl_tp[1] + 3;       // rainure du bas (les parties)
    yA  = yB + pl_cw + 4;            // rainure du haut (le tout)
    yPA = yA + pl_cw + 3;            // logements haut
    yT  = yPA + pl_tp[1] + 3;        // bandeau titre
    H   = yT + 15;
    difference() {
        chplate(pl_W, H, pl_ep, 1);
        for (y = [yA, yB]) {
            translate([pl_m, y, pl_fond]) cube([pl_cl, pl_cw, 10]);
            for (i = [1:9]) translate([pl_m + canal_jeu/2 + i*u - 0.3, y - 0.1, pl_fond - 0.4]) cube([0.6, pl_cw + 0.2, 1]);
        }
        for (y = [pl_m, yPA]) for (x = [pl_m, (pl_W - pl_tp[0])/2, pl_W - pl_m - pl_tp[0]])
            translate([x, y, pl_ep - 1.6]) cube([pl_tp[0], pl_tp[1], 2]);
    }
    // titre et pictos en relief
    translate([pl_m + 2, yT + 6.5, pl_ep - 0.01]) txt(titre, 7.5, 1, "left");
    for (i = [0:len(icos) - 1]) translate([pl_W - pl_m - 10 - i*21, yT + 6.5, pl_ep - 0.01]) linear_extrude(1) scale(0.78) ico(icos[i]);
    // butée gauche commune soulignée (alignement)
    translate([pl_m - 2.4, yB - 1, pl_ep - 0.01]) cube([1.2, yA + pl_cw - yB + 2, 1]);
}

// ---------------------------------------------------------------------
//  7. Enclos du zoo (parties / tout, niveau 1 objets)
// ---------------------------------------------------------------------
module anneau(a, b, ep = 2.4, h = 10)
    linear_extrude(h) difference() { scale([a/2, b/2]) circle(1, $fn = 120); offset(-ep) scale([a/2, b/2]) circle(1, $fn = 120); }
module enclos_tout()   { anneau(200, 150, 2.6, 12); }
module enclos_partie() { anneau(88, 64, 2.4, 9); }

// ---------------------------------------------------------------------
//  8. Partage : coupelles des pirates et coffre au trésor
// ---------------------------------------------------------------------
module coupelle() {
    difference() { cylinder(d = 46, h = 10); translate([0, 0, 2]) cylinder(d = 42, h = 20); translate([0, 0, 1.4]) linear_extrude(1) scale(1.3) ico_pirate(); }
}
module coffre() {
    difference() {
        chbox(76, 52, 34, 1);
        translate([2.4, 2.4, 2.4]) cube([76 - 4.8, 52 - 4.8, 40]);
        translate([38, 1, 17]) rotate([90, 0, 0]) linear_extrude(1.01) scale(1.4) ico_piece();
    }
}

// ---------------------------------------------------------------------
//  9. Tour verticale : comparaison (2 colonnes) ou frise ordinale (1 colonne)
// ---------------------------------------------------------------------
module tour(nc = 2, numeros = false, haut = 10) {
    cw = u + canal_jeu; rib = 3; dep = 13; flange = numeros ? 15 : 0;
    W = nc*cw + (nc + 1)*rib + flange;
    Ht = haut*u + 4 + 4;
    // pied
    translate([0, -38, 0]) chbox(W, 38 + 3 + 14, 4, 0.8);
    // dos
    translate([0, 0, 0]) cube([W, 3, Ht]);
    // nervures
    for (i = [0:nc]) translate([flange + i*(cw + rib), -dep, 0]) cube([rib, dep, Ht]);
    // repères tous les u
    for (i = [0:nc]) for (k = [1:haut]) translate([flange + i*(cw + rib) - 0.3, -dep - 0.6, 4 + k*u - 0.4]) cube([rib + 0.6, 0.8, 0.8]);
    if (numeros) {
        translate([0, -dep, 0]) cube([flange, dep, Ht]);
        for (k = [0:haut]) translate([flange/2, -dep + 0.01, 4 + k*u + (k == 0 ? 3 : -5)]) rotate([90, 0, 0]) txt(str(k), 6, 1);
        for (k = [0:haut]) translate([flange - 5, -dep - 0.8, 4 + k*u - 0.4]) cube([5, 0.8, 0.8]);
    }
}

// ---------------------------------------------------------------------
//  10. Décors debout (niveau 1) : silhouette + socle
// ---------------------------------------------------------------------
module decor(t = "maison", label = "") {
    translate([0, 0, 0]) chbox(56, 20, 5, 0.8);
    translate([28, 11.5, 4.99]) rotate([90, 0, 0]) linear_extrude(3) translate([0, 26]) scale(3.2) ico(t);
    if (label != "") translate([28, 0.6, 2.5]) rotate([90, 0, 0]) txt(label, 3.6, 1.6);
}
module foret() {
    chbox(70, 20, 5, 0.8);
    for (x = [14, 35, 56]) translate([x, 11.5, 4.99]) rotate([90, 0, 0]) linear_extrude(3) translate([0, (x == 35 ? 24 : 19)]) scale(x == 35 ? 3.3 : 2.6) ico_sapin();
}

// ---------------------------------------------------------------------
//  NUMÉRATION
// ---------------------------------------------------------------------
// 11. Plateau « escalier des nombres » 1 → 10
module escalier() {
    col = 14; pitch = u + 0.6; base = 2.4; Wd = col + 10*u + 0.6 + 2; Dp = 10*pitch + 4;
    difference() {
        union() {
            chplate(Wd, Dp, base, 0.6);
            chbox(col, Dp, base + 5, 0.6);
            for (r = [0:9]) translate([col + (r + 1)*u + 0.6, 2 + r*pitch, 0]) cube([1.6, pitch, base + 4]);
            translate([0, 0, 0]) cube([Wd, 2, base + 4]);
        }
        for (r = [0:9]) translate([col/2, 2 + r*pitch + pitch/2, base + 5 - 0.99]) txt(str(r + 1), r == 9 ? 6.4 : 8, 1);
    }
}
// 12. Ligne graduée 0 → 10 : règle posée sur la table, les barres s'alignent
//     contre son bord haut et contre la butée du zéro ; flèche-repère à part
module ligne_graduee(k = 10) {
    m = 8; L = k*u + 2*m; Wr = 30; ep = 4;
    difference() {
        chbox(L, Wr, ep, 0.6);
        for (i = [0:k]) translate([m + i*u - 0.4, 18, ep - 0.8]) cube([0.8, 13, 1]);
        for (i = [0:k - 1]) translate([m + i*u + u/2 - 0.3, 24, ep - 0.6]) cube([0.6, 7, 1]);
    }
    for (i = [0:k]) translate([m + i*u, 10, ep - 0.01]) txt(str(i), 7, 0.8);
    translate([m - 3, Wr - 0.01, 0]) chbox(3, 24, ep + 5, 0.4);       // butée du zéro
}
module fleche() {
    chbox(14, 14, 3, 0.5);
    translate([7, 9, 2.99]) rotate([90, 0, 0]) linear_extrude(2) polygon([[-6, 22], [6, 22], [0, 0]]);
}
// 13. Constellations : dé (1–6) et cadres de 10 (1–10)
module constellation_de(v = n) {
    pts = [[], [[0,0]], [[-1,1],[1,-1]], [[-1,1],[0,0],[1,-1]], [[-1,1],[1,1],[-1,-1],[1,-1]],
           [[-1,1],[1,1],[0,0],[-1,-1],[1,-1]], [[-1,1],[1,1],[-1,0],[1,0],[-1,-1],[1,-1]]];
    chbox(34, 34, 3, 0.6);
    for (p = pts[v]) translate([17 + p[0]*9, 17 + p[1]*9, 2.99]) cylinder(d1 = 6, d2 = 5, h = 1.4);
}
module cadre10(v = n) {
    c = 11; W = 5*c + 6; H = 2*c + 6;
    difference() {
        chbox(W, H, 4, 0.6);
        for (i = [0:9]) translate([3 + (i % 5)*c + 0.6, 3 + (1 - floor(i/5))*c + 0.6, 2.4]) cube([c - 1.2, c - 1.2, 3]);
    }
    for (i = [0:v - 1]) translate([3 + (i % 5)*c + c/2, 3 + (1 - floor(i/5))*c + c/2, 2.39]) cylinder(d1 = 7.4, d2 = 6.6, h = 2.6);
}
// 14. Grille 10 × 10 (carrés, rectangles, diviseurs, triangulaires…)
module grille() {
    p = u + 0.2; m = 3; W = 10*p + 2*m;
    difference() {
        union() { chplate(W, W, 2.4, 0.6); difference() { cube([W, W, 6]); translate([m, m, -1]) cube([10*p, 10*p, 10]); } }
        for (i = [1:9]) {
            w = (i == 5) ? 1.4 : 0.6;
            translate([m + i*p - w/2, m, 1.8]) cube([w, 10*p, 1]);
            translate([m, m + i*p - w/2, 1.8]) cube([10*p, w, 1]);
        }
    }
}
// 15. Plaque de 100 (10 × 10 unités)
module plaque100() {
    S = 10*u - jeu;
    difference() {
        chbox(S, S, 5, 0.8);
        for (i = [1:9]) {
            translate([i*S/10, S/2, 5]) rotate([0, 45, 0]) cube([1.4, S + 2, 1.4], center = true);
            translate([S/2, i*S/10, 5]) rotate([45, 0, 0]) cube([S + 2, 1.4, 1.4], center = true);
        }
    }
}
// 16. Bandes fractions (unité = 180 mm)
module fraction(d = n) {
    Lu = 180; l = Lu/d - jeu; W = u - jeu; hf = 6;
    lab = (d == 1) ? "1" : str("1/", d);
    s = (d <= 4) ? 6 : (d <= 6) ? 5 : 4;
    for (i = [0:d - 1]) translate([0, i*(W + 3), 0]) {
        chbox(l, W, hf, 0.6);
        translate([l/2, W/2, hf - 0.01]) txt(lab, s, 0.8);
    }
}

// ---------------------------------------------------------------------
//  Sélection
// ---------------------------------------------------------------------
if (part == "barre") barre(n);
else if (part == "barre_evidee") barre_evidee(n);
else if (part == "cube") cube_unite();
else if (part == "lot_cubes") lot_cubes(10);
else if (part == "jeton") jeton(jeton_type);
else if (part == "lot_jetons") lot_jetons(jeton_type, n);
else if (part == "etiquette") etiquette(mot);
else if (part == "plateau_transformation") plateau("TRANSFORMATION", ["maison", "sapin", "maison"]);
else if (part == "plateau_parties_tout") plateau("PARTIES / TOUT", ["croco", "panda", "tigre"]);
else if (part == "plateau_partage") plateau("PARTAGE", ["pirate", "piece", "coffre"]);
else if (part == "plateau_comparaison") plateau("COMPARAISON", ["bonbon", "bonbon"]);
else if (part == "plateau_comparaison_mult") plateau("FOIS PLUS / FOIS MOINS", ["tortue", "lievre"]);
else if (part == "plateau_gain_perte") plateau("GAIN / PERTE", ["passager", "bus"]);
else if (part == "enclos_tout") enclos_tout();
else if (part == "enclos_partie") enclos_partie();
else if (part == "coupelle") coupelle();
else if (part == "coffre") coffre();
else if (part == "toise") tour(2, false);
else if (part == "frise_verticale") tour(1, true);
else if (part == "decor") decor(jeton_type, mot);
else if (part == "foret") foret();
else if (part == "escalier") escalier();
else if (part == "ligne_graduee") ligne_graduee(10);
else if (part == "fleche") fleche();
else if (part == "constellation_de") constellation_de(n);
else if (part == "cadre10") cadre10(n);
else if (part == "grille") grille();
else if (part == "plaque100") plaque100();
else if (part == "fraction") fraction(n);
