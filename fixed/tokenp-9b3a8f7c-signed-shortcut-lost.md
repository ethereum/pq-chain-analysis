---
id: tokenp-9b3a8f7c-signed-shortcut-lost
format: 2
title: USDp holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  name: TokenP
  code: verified
  code_url: https://etherscan.io/address/0x83de446e5076877263828e9120b0ea8b0bc0d0e4#code
  proxy_of: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell USDp holders to use approve or the signed transfer functions instead of permit once their accounts
  take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000083de446e5076877263828e9120b0ea8b0bc0d0e4'
  says: the proxy runs TokenP at 0x83de446e
  for:
  - what
- id: name
  call: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  fn: symbol()(string)
  is: USDp
  says: the token is USDp
  for:
  - what
- id: supply
  call: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  fn: totalSupply()(uint256)
  is: '315551149385902868651570'
  says: 315,551 USDp are in supply
  for:
  - what
  - whose
- id: self-usdp
  call: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b3a8f7cec208e247d97dee13313690977e24459'
  is: '0'
  says: the token contract holds none of its own USDp; the supply sits with holders
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b3a8f7cec208e247d97dee13313690977e24459'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b3a8f7cec208e247d97dee13313690977e24459'
  is: '100000000'
  says: the address holds 1 HEX, the only token sent to it
  for:
  - notes
- id: permit-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: _approve(owner, spender, value);
  says: permit, guarded only by deadline and nonce, approves the owner's tokens
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: sigcheck-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: utils/cryptography/SignatureChecker.sol
  lines:
  - 32
  - 39
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: a signer with code is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-2
  - what
- id: auth-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: contracts/tokens/TokenP/EIP3009.sol
  line: 249
  has: if (!SignatureChecker.isValidSignatureNow(signer, digest, signature)) {
  says: the EIP-3009 functions verify through SignatureChecker
  for:
  - action
  - evidence-2
  - what
- id: twa-bytes-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: contracts/tokens/TokenP/EIP3009.sol
  lines:
  - 110
  - 123
  has: _transferWithAuthorization(from, to, value, validAfter, validBefore, nonce, signature);
  says: transferWithAuthorization takes a signature of any length
  for:
  - action
  - evidence-2
  - what
- id: rwa-bytes-src
  source: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  file: contracts/tokens/TokenP/EIP3009.sol
  lines:
  - 144
  - 157
  has: _receiveWithAuthorization(from, to, value, validAfter, validBefore, nonce, signature);
  says: receiveWithAuthorization takes a signature of any length
  for:
  - action
  - evidence-2
  - what
- id: permit-sel
  selector: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - justification
- id: approve-sel
  selector: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-3
  - justification
- id: no-pause
  selector: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x83de446e5076877263828e9120b0ea8b0bc0d0e4'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: authority
  call: '0x9b3a8f7cec208e247d97dee13313690977e24459'
  fn: authority()(address)
  is: '0x94ea8800444017695345156319e96bdb1e355f7a'
  says: the proxy's AccessManager, named in the notes as able to authorize an upgrade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9b3a8f7c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDp proxy (TokenP): permit does ECDSA.recover only, with no ERC-1271 path, guarded by deadline and
    nonce, no pause; approve still works directly. The EIP-3009 functions pass the full signature to ERC-1271 and
    are not affected (#1030 ruling). Confirmed INFORMATIONAL PQ-19, live; whose users. The refuter agreed. After
    the verifier''s rejection, added an authority() check for the AccessManager the notes name.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only (ERC20PermitUpgradeable.sol:64), approve stays (ERC20Upgradeable.sol:143-145), EIP-3009 uses SignatureChecker; no pause selector, so live"
  claims: "2d33ed78abb51b25310f1e1fff9e9cd7882093ff0e065a5e13b45b2a6db5e813"
related: []
---

## What happens

USDp (315,551 in supply) lets holders approve directly or by permit, an ECDSA-only signature with no pause, so live. A holder whose account takes real code loses permit; approve and the signed transfers, which ask such accounts via ERC-1271, still work, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x83de446e5076877263828e9120b0ea8b0bc0d0e4#code) recovers the signer with ECDSA and approves the owner's tokens; it never asks the owner's account.
- [transferWithAuthorization](https://etherscan.io/address/0x83de446e5076877263828e9120b0ea8b0bc0d0e4#code) and receiveWithAuthorization ask a signer that has code through ERC-1271.
- [approve](https://etherscan.io/address/0x83de446e5076877263828e9120b0ea8b0bc0d0e4#code) lets the holder set the same allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of TokenP at 0x83de446e. permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, consumes the owner's nonce, recovers the signer with ECDSA.recover (line 64) and approves the owner's tokens (line 69); no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 143-145) sets the caller's allowance with no signature. The EIP-3009 functions (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization, EIP3009.sol) verify through _requireValidSignature (lines 245-252), which calls SignatureChecker.isValidSignatureNow (5.6.1, lines 32-39): ECDSA only when the signer has no code, otherwise ERC-1271 with the full signature, so a holder with real code keeps those paths. TokenP has no pause; its AccessManager-restricted functions are mint, burnSelf, burnFrom and upgrades, not permit, so permit is live at the block. The AccessManager 0x94ea8800 can authorize an upgrade that would change permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 47-70 recover with ECDSA only; the 1271 selector in the code belongs to the EIP-3009 functions.
- Ruled out: a pause: neither pause() nor paused() is in the implementation's code.
- Ruled out: other assets: Etherscan lists one HEX transfer to the address and no NFT or ERC-1155 transfers (leads); it holds 1 HEX, no ETH and no USDp. The card makes no claim about what it holds.
- Ruled out: the EIP-3009 functions as affected: SignatureChecker asks a signer with code through ERC-1271 with the full signature, so they are not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
