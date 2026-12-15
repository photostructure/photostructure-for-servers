/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{A as e,j as t,t as n}from"./Lazy.js";import{W as r}from"./Array.js";var i=e(`viewer`,`editor`,`admin`);function a(e){return`role-`+e}var o=n(()=>r(globalThis?.navigator?.userAgent));function s(e){return!0===document?.body?.classList?.contains(e)}var c=t(()=>s(`electron`));t(()=>s(`linux`));var l=t(()=>s(`mac`));t(()=>s(`win`));var u=t(()=>s(`ipad`)||s(`safari`)||s(`iphone`)),d=t(()=>s(`ipad`)||s(`safari`)&&!s(`iphone`)&&navigator?.maxTouchPoints>1?(document?.body?.classList?.add(`ipad`),document?.body?.classList?.remove(`mac`),!0):!1);function f(){return s(a(i.admin))}function p(){return s(a(i.editor))||f()}function m(){return s(`enable-archive`)}function h(){return s(`enable-remove`)}function g(){return s(`enable-delete`)}function _(){return s(`enable-sign-in`)}function v(){return s(`enable-mobile-apps`)}var y=t(()=>/\bmacintosh\b|mac os x/i.exec(o())!=null);export{v as a,d as c,c as d,l as f,g as i,f as l,o as m,p as n,h as o,y as p,m as r,_ as s,s as t,u};