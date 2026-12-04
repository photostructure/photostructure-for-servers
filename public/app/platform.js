/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{A as e,k as t,t as n}from"./Lazy.js";import{V as r}from"./Array.js";var i=t(`viewer`,`editor`,`admin`);function a(e){return`role-`+e}var o=n(()=>r(globalThis?.navigator?.userAgent));function s(e){return!0===document?.body?.classList?.contains(e)}var c=e(()=>s(`electron`));e(()=>s(`linux`));var l=e(()=>s(`mac`));e(()=>s(`win`));var u=e(()=>s(`ipad`)||s(`safari`)||s(`iphone`)),d=e(()=>s(`ipad`)||s(`safari`)&&!s(`iphone`)&&navigator?.maxTouchPoints>1?(document?.body?.classList?.add(`ipad`),document?.body?.classList?.remove(`mac`),!0):!1);function f(){return s(a(i.admin))}function p(){return s(a(i.editor))||f()}function m(){return s(`enable-archive`)}function h(){return s(`enable-remove`)}function g(){return s(`enable-delete`)}function _(){return s(`enable-sign-in`)}var v=e(()=>/\bmacintosh\b|mac os x/i.exec(o())!=null);export{h as a,f as c,l as d,v as f,g as i,u as l,p as n,_ as o,o as p,m as r,d as s,s as t,c as u};