/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{l as e}from"./SvgIcon.js";import{t}from"./AccountMenu.js";import{t as n}from"./onReady.js";n(()=>{let n=document.getElementById(`account-menu`);e(t,{ownerCsrfToken:n.dataset.ownerCsrfToken,ownerEmail:n.dataset.ownerEmail}).mount(n)});