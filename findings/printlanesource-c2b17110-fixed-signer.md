---
id: printlanesource-c2b17110-fixed-signer
format: 2
title: This Pyth price source rejects prints if Pyth's key takes code unreplaced
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if Pyth's signing key moves to real code before Pyth lists a replacement in its verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  name: "PrintLaneSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pyth lists a replacement signing key in its verifier before its current key takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 144
  has: pop(staticcall(gas(), 1, m, 0x80, 0, 0x20))
  says: a print's signer is recovered by the ecrecover precompile only
  for: [evidence-1, what]
- id: rule
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 179
  has: if (signer == pin && pin != address(0)) return true;
  says: the pinned key passes, and any other signer is asked of Pyth's verifier
  for: [evidence-1, what]
- id: isvalid
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 181
  has: mstore(0, shl(224, 0xd5f50582)) // isValidSigner(address)
  says: the verifier is asked isValidSigner for a signer that is not the pin
  for: [what, action]
- id: post
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/PrintLaneSource.sol
  line: 108
  has: if (!pinOnly && !PythProCheck.signerOk(s, address(0), VERIFIER)) revert BadPullSigner();
  says: a posted print is kept only when its signer passes that rule
  for: [what, notes]
- id: pinimmut
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/PythProBase.sol
  line: 32
  has: address internal immutable PIN;
  says: the pinned key is fixed at deployment
  for: [what, notes]
- id: entry
  selector: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  fn: post(bytes,bool)
  says: the print-posting entry point is in the runtime
  for: [what, evidence-2]
- id: pinonly
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/PrintLaneSource.sol
  line: 107
  has: bool pinOnly = !verify && s == PIN && block.timestamp <= PIN_UNTIL && l & OFF == 0;
  says: a print is kept on the pin alone only when the recovered signer equals the pinned key
  for: [what, evidence-1, notes]
- id: config
  call: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  fn: config()(address,address,address,uint256,uint256)
  is: ['0x000000000035d750d1f69a9849e8a976f25c01ef', '0xacea761c27a909d4d3895128ebe6370fde2df481', '0x26fb61a864c758ae9fba027a96010480658385b9', '2077357410', '3000']
  says: the front, Pyth's verifier, the pinned key and the pin's end (2035)
  for: [action, what]
- id: pin-listed
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  fn: isValidSigner(address)(bool)
  args: ['0x26fb61a864c758ae9fba027a96010480658385b9']
  is: 'true'
  says: Pyth's verifier lists the pinned key at the block
  for: [action, justification]
- id: pin-eoa
  code: '0x26fb61a864c758ae9fba027a96010480658385b9'
  is: empty
  says: the pinned key has no code at the block
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: post keeps a print signed by the immutable pin (PrintLaneSource.sol:107) or a key Pyth's verifier lists (108); the verifier lists the pin; same code as 0x1e6af43d"
  claims: "6f84d9f4c468da0637f4423ba795236267ae20500951609317704b35eebb0e4d"
related: [printlanesource-1e6af43d-rotate-signer-before-migrating, printlanesource-badee271-fixed-signer]
---

## What happens

This price source keeps a Pyth Pro print only if its ECDSA signer is a pinned Pyth key or a key Pyth's verifier lists. If Pyth's key takes real code, prints it signs fail; prints from a replacement key Pyth lists still pass. An EIP-7702 delegation keeps working.

## Evidence

- A print's signer comes from the ecrecover precompile and passes on the pin or through the verifier ([PythProCheck.sol:144](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).
- The pinned key is an immutable set at deployment ([PythProBase.sol:32](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).

## Reviewer notes

### Mechanism

post(bytes,bool) (0xde015fde) calls PythProCheck.check, which recovers the print's signer with the ecrecover precompile (PythProCheck.sol:144). PrintLaneSource.sol:107 keeps a print on the pin alone when the recovered signer equals the immutable PIN (PythProBase.sol:32), the poster does not ask for verification and the pin has not expired; otherwise line 108 keeps it only when Pyth's verifier answers isValidSigner true (PythProCheck.sol:179-181). Under EIP-8151 a key with real code recovers no address, so neither branch passes for it; a key Pyth newly lists in the verifier passes the second. The same code is filed on 0x1e6af43d and 0xbadee271.

### Checks

- eth_getCode at block 26,590,000: 3,477 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- verified source read from Sourcify at the block: src/propamm/PrintLaneSource.sol, PythProBase.sol, libraries/PythProCheck.sol
- config() at the block returns front 0x35d750d1, verifier 0xacea761c, pin 0x26fb61a8, pin end 2077357410, lead 3000
- Live: the pin is valid until 2077357410 (2035) and Pyth's verifier lists it.
- Ruled out: a fixed-signer card in the strict sense: any key Pyth's verifier lists also passes, so Pyth can replace its key there; the verifier is Pyth's own contract.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 path (no 0x1626ba7e in the runtime)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): same verified code as printlanesource-1e6af43d; config, the verifier's listing of the pin and the pin's code read at the block; confirmed.
