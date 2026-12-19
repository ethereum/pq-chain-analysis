---
id: spiral-10101011-signed-shortcut-lost
format: 2
title: Spiral holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  name: Spiral
  code: verified
  code_url: https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code
  copies: 2
  family: 99993c64df4eaeb3af96d192e3f867bf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-def
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: function permit(
  says: 'permit is the signed path: it takes the holder, the spender, the value and a signature'
  for:
  - what
- id: permit-recover
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: require(signer == owner,
  says: the recovered address must equal the holder named in the call, or permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-call
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 158
  - 160
  has: signer == address(0)
  says: a recovery that returns no address is treated as an invalid signature, so permit reverts
  for:
  - what
- id: approve-def
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount)
  says: approve is the direct path to the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 137
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, in plain or compiled two-step form
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  has: 0b135d3f
  absent: true
  says: the compiled two-step form of the ERC-1271 selector constant is not in the runtime code either
  for:
  - evidence-2
  - what
- id: permit-fn
  selector: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
- id: approve-fn
  selector: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
- id: supply
  call: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: totalSupply()(uint256)
  is: 0
  says: no SPR exists at this address at the block
  for:
  - justification
  - what
- id: name
  call: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: name()(string)
  is: Spiral
  says: the token's name is Spiral
  for:
  - what
- id: symbol
  call: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: symbol()(string)
  is: SPR
  says: the token's symbol is SPR
  for:
  - what
- id: governance
  call: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  fn: governance()(address)
  is: '0xf57fe26b1986BD8c69EFd65A806377E523aCE6ed'
  says: the governance key is 0xf57fe26b1986BD8c69EFd65A806377E523aCE6ed
  for:
  - what
- id: gov-code
  code: '0xf57fe26b1986bd8c69efd65a806377e523ace6ed'
  is: empty
  says: the governance key is an account with no code
  for:
  - what
- id: gov-nonce
  nonce: '0xf57fe26b1986bd8c69efd65a806377e523ace6ed'
  is: 23
  says: the governance key has sent 23 transactions, so it is a live key
  for:
  - action
  - what
- id: set-vault
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: Contracts/Token/Spiral.sol
  lines:
  - 44
  - 46
  has: require(msg.sender == governance, "!governance");
  says: only governance can name a vault
  for:
  - what
- id: mint-gated
  source: '0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb'
  file: Contracts/Token/Spiral.sol
  lines:
  - 13
  - 15
  has: require(isVault[msg.sender], "!vault");
  says: only a named vault can mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10101011-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Spiral (verified source): the token''s permit recovers the holder with the ecrecover precompile
    and requires it to equal the holder named in the call, with no ERC-1271 fallback in code or bytecode, so a holder
    whose account takes real code loses permit while direct approve keeps working — PQ-19, INFORMATIONAL (the row
    was LOW): the migration-notice shape, nothing locked. Dormancy is checked and stated: totalSupply() is 0 at
    block 26,438,999, so no holder relies on permit today, but the path is not closed — governance (0xf57f..., codeless,
    23 transactions) can still name a vault and mint. The family''s second copy is named nowhere in the dossier
    or the study tables, while the row''s study data counts 13 calls in 90 days across the family''s 2 addresses
    and the dossier''s own read counts 0 for this address — a copy-hunt item for the lead. Refuters: both agreed
    with no objections (the first on 13 attempts with its own reads of the live code keccak, the permit recovery,
    the ERC-1271 absence, the direct approve, the 0 supply and the governance liveness; the second on 13 attempts
    with its own checks of the erc1271 absence, the direct path, the 0 ETH and 0 supply); reader settled from the
    sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with the ecrecover precompile and requires signer==owner, no ERC-1271 fallback exists, and direct approve remains, so a code migration loses only permit, as PQ-19 says."
  claims: "96a20ead38d5edb9818bb221e230baa308d24b07122f13c43f2ac0041c9a98e8"
related: []
---

## What happens

The Spiral token lets a holder set an allowance with a signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No SPR exists at the block, so no holder relies on it today; governance can still name a vault and mint.

## Evidence

- [permit](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) recovers the signer with the ecrecover precompile and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) sets the caller's own allowance with no signature; neither ERC-1271 selector is in the code.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 49-68) checks the deadline, hashes the Permit struct with the token's domain, and recovers the signer on line 64: ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 157) and treats a zero answer as an invalid signature (lines 158-160), which reverts. The recovered address must equal the owner named in the call (line 65) before the allowance is set. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. Nothing in the verified source asks an address's code, and the runtime code holds neither ERC-1271 selector, in plain or compiled two-step form. Under EIP-8151 the precompile returns no address when the recovered account holds real code, so that holder's permit reverts; an account with an EIP-7702 delegation still recovers. At the block totalSupply is 0, so no SPR exists at this address. The governance key 0xf57fe26b1986BD8c69EFd65A806377E523aCE6ed is codeless with 23 transactions, can set a vault (setVault), and only a vault can mint, so the token can still begin to be used.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 fallback for holders with code: neither isValidSignature selector is in the runtime code, in plain or compiled two-step form, and no line of the verified source calls an address's code.
- Ruled out: Another signed path left out: the only ecrecover call in the verified source is the one inside the ECDSA library that permit uses; the token's other functions take no signature.
- Ruled out: The path closed for good: it is not. Governance is a codeless key with 23 transactions, it can still name a vault, and a vault can mint.
- Ruled out: The copy: the row's study data counts 13 calls in 90 days across the family's 2 addresses, while the dossier's own read counts 0 calls to this address in that window; the dossier does not name the other address, so this card says nothing about that copy's state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
