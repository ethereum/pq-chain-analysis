---
id: token-aaa863ae-signed-shortcut-lost
format: 2
title: RABX holders lose permit when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed permit path only by moving its account to real code; a direct approve call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xbbb8ea174354bae62a0a158d9c425bf5a2f96277#code
  proxy_of: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  copies: 2
  family: cbec01b4f87ba3a262e5087c057a936f
  upgradeable: 'yes'
  admin: '0xddd4cc82f3c6967ab725d877f70a9eeed7a7b6a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call still sets the
  allowance.
evidence_level: source
checks:
- id: impl
  storage: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bbb8ea174354bae62a0a158d9c425bf5a2f96277'
  says: the EIP-1967 implementation slot holds the verified Token implementation
  for:
  - evidence-3
- id: admin-slot
  storage: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty, so upgrades use the implementation's own authorisation
  for:
  - admin
- id: proxy-code
  code: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  is: contract
  bytes: 130
  says: the address is a 130-byte proxy contract
  for:
  - evidence-3
- id: gov
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: governance()(address)
  is: '0xddd4cc82f3c6967ab725d877f70a9eeed7a7b6a6'
  says: the governance address stored at the block
  for:
  - admin
  - evidence-3
  - what
- id: gov-code
  code: '0xddd4cc82f3c6967ab725d877f70a9eeed7a7b6a6'
  is: contract
  says: the governance address is a contract
  for:
  - admin
- id: supply
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: symbol
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: symbol()(string)
  is: RABX
  says: the token's symbol is RABX
  for:
  - what
- id: permit-fn
  selector: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes permit
  for:
  - what
- id: approve-fn
  selector: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  fn: approve(address,uint256)
  says: the implementation exposes a direct approve
  for:
  - evidence-2
  - what
- id: permit-forward
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: project/contracts/Token.sol
  lines:
  - 162
  - 167
  has: super.permit(owner, spender, value, deadline, v, r, s);
  says: Token's permit forwards to the ERC-20 permit implementation
  for:
  - what
- id: permit-recover
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 189
  - 193
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovers with the ecrecover precompile and treats a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: project/contracts/Token.sol
  lines:
  - 148
  - 150
  has: function mintByGovernance(address to, uint256 amount) external virtual onlyGovernance notBlacklisted(to)
  says: minting is restricted to the governance address
  for:
  - evidence-3
  - what
- id: gov-mod
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: project/contracts/Token.sol
  lines:
  - 60
  - 65
  has: if (msg.sender != _getTokenStorage().governance) {
  says: the onlyGovernance modifier checks the caller against the governance address
  for:
  - evidence-3
  - what
- id: auth
  source: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  file: project/contracts/Token.sol
  lines:
  - 254
  - 258
  has: if (msg.sender != _getTokenStorage().governance) {
  says: only the governance address can upgrade the implementation
  for:
  - admin
- id: no-1271
  bytecode: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbbb8ea174354bae62a0a158d9c425bf5a2f96277'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner-eoa
  code: '0xaa92fd871c78680b2024bd7fe91bc04ea819cd60'
  is: empty
  says: the permit signer account holds no code at the block
  for:
  - what
- id: permit-accepts
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaa92fd871c78680b2024bd7fe91bc04ea819cd60'
  - '0x000000000000000000000000000000000000beef'
  - 1
  - 9999999999
  - 28
  - '0x35e0bbc2d7ae794eac33f625afa4da55aa1cfd8afdac51315ba86322528b17f4'
  - '0x6b2af8122996d88e12ae4c4e06aaae613b60ee4d51b6806b5c37238db668737f'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a permit signed by an account with no code is accepted when another address sends it
  for:
  - justification
  - what
- id: permit-wrong-holder
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000beef'
  - 1
  - 9999999999
  - 28
  - '0x35e0bbc2d7ae794eac33f625afa4da55aa1cfd8afdac51315ba86322528b17f4'
  - '0x6b2af8122996d88e12ae4c4e06aaae613b60ee4d51b6806b5c37238db668737f'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered signer is not the named holder reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: permit-bad-sig
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaa92fd871c78680b2024bd7fe91bc04ea819cd60'
  - '0x000000000000000000000000000000000000beef'
  - 1
  - 9999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a malformed signature reverts in the ECDSA recovery with ECDSAInvalidSignature
  for:
  - evidence-1
- id: approve-direct
  call: '0xaaa863ae8ba3fafed698774f1b09587b67c18b8e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call from another account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-aaa863ae, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RABX is an upgradeable ERC-20 token behind an ERC1967 proxy (implementation 0xbbb8ea17..., admin/governance
    0xddd4cc82... which is the only upgrader and minter): permit recovers the holder with ECDSA and reverts unless
    it equals the holder, while approve sets the caller''s own allowance directly; under EIP-8151 permit stops for
    holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked, the token holds $0. At the block totalSupply is 0, the token is not paused, a valid permit
    succeeds, a mismatched holder reverts ERC2612InvalidSigner, and neither ERC-1271 selector is in the implementation
    code. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RABX's permit is OpenZeppelin ECDSA-only behind an initialized proxy, with direct approve beside it; total supply is 0 and only governance can mint."
  claims: "3470483397e27843d3d0169da98684e0f93ec7c4ab728fbacf66cb6edf4cc4b8"
related: []
---

## What happens

The RABX token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; a direct approve call stays open, and an EIP-7702 delegation keeps working. Total supply is zero at this block; only its governance can mint.

## Evidence

- [permit](https://etherscan.io/address/0xbbb8ea174354bae62a0a158d9c425bf5a2f96277#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbbb8ea174354bae62a0a158d9c425bf5a2f96277#code) sets the caller's own allowance by a direct call, with no signature.
- [The token proxy](https://etherscan.io/address/0xaaa863ae8ba3fafed698774f1b09587b67c18b8e) runs this implementation; its total supply at the block is zero and only its governance can mint.

## Reviewer notes

### Mechanism

Token is an upgradeable ERC-20 behind an ERC1967 proxy at this address; the EIP-1967 implementation slot holds 0xbbb8ea174354bae62a0a158d9c425bf5a2f96277 (verified Token). Token.permit (project/contracts/Token.sol, lines 162-167) forwards to ERC20PermitUpgradeable.permit (lines 47-70), which checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover(hash, v, r, s) (line 64), reverts unless signer == owner (lines 65-67), then calls _approve(owner, spender, value). ECDSA.recover calls the ecrecover precompile and treats a zero result as ECDSAInvalidSignature (ECDSA.sol, lines 189-193); under EIP-8151 the precompile returns empty output when the recovered account has real code, so permit reverts for such a holder, while an EIP-7702 delegation still recovers. Token.approve (Token.sol, lines 170-172) sets _msgSender()'s allowance through ERC20Upgradeable.approve (lines 143-147) with no signature. The code has no ERC-1271 path. At block 26,438,999 totalSupply() is 0, paused() is false, and governance() is 0xddd4cc82f3c6967ab725d877f70a9eeed7a7b6a6, which can mint (mintByGovernance, line 148) and upgrade (_authorizeUpgrade, lines 254-258).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-check path for a holder with real code: neither isValidSignature selector is in the implementation's bytecode, and permit has no branch that asks the holder's account.
- Ruled out: Another signed function: ECDSA.recover is used only in ERC20PermitUpgradeable.permit; transfer, transferFrom and approve take no signature.
- Ruled out: A fixed gas amount on the way to the recovery: ECDSA.recover calls the ecrecover builtin, which forwards the remaining gas; the code fixes no gas amount, so the higher recovery cost breaks nothing by itself.
- Ruled out: A signature re-checked after another party relied on it: permit checks the signature and sets the allowance in the same call, and nothing stores a signature for a later check.
- Ruled out: A closed or unused path: the proxy is initialized (governance() is set) and not paused; totalSupply() is zero at the block and its governance can mint, so the notice applies to holders minted later. This card covers only this address's own state; 2 addresses run this code.
- Ruled out: A sender-gas-limits or fixed-gas path: the only recovery is permit's ECDSA.recover, which forwards the remaining gas, and the dossier lists no replay or failing transaction for this row; the card rests on verified source and calls at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
