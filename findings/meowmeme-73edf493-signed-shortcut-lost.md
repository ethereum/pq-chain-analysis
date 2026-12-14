---
id: meowmeme-73edf493-signed-shortcut-lost
format: 2
title: MeowMeme token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  name: MeowMeme
  code: verified
  code_url: https://etherscan.io/address/0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9#code
  proxy_of: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell MeowMeme holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: impl
  storage: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  says: the proxy runs the MeowMeme implementation
  for:
  - evidence-3
  - what
- id: initialized
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: name()(string)
  is: MeowMeme
  says: the proxy is initialized as the MeowMeme token
  for:
  - what
- id: supply
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: totalSupply()(uint256)
  is: '9999999999000000045000000000'
  says: about 10 billion tokens (18 decimals) exist at the block
  for:
  - evidence-3
- id: upgrade
  source: '0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9'
  file: src/token/MeowMeme.sol
  lines:
  - 46
  - 50
  has: onlyOwner
  says: the owner authorizes upgrades of the token
  for:
  - what
- id: owner
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: owner()(address)
  is: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  says: the token has a set owner
  for:
  - what
- id: owner-code
  code: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so it can still sign and send
  for:
  - what
- id: pool-tokens
  call: '0xeef132880da51954b9b23f7d1da2e4cb7e0d20c2'
  fn: token0()(address)
  is: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  says: this pool trades MeowMeme
  for:
  - evidence-3
  - whose
- id: pool-bal
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeef132880da51954b9b23f7d1da2e4cb7e0d20c2'
  is: '9332025352373621044198957838'
  says: the pool holds about 9.33 billion tokens
  for:
  - evidence-3
  - whose
- id: holder-1
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: balanceOf(address)(uint256)
  args:
  - '0xE56955435033d3a1f51d95333EF81A00954bBF87'
  is: '111427859189561263000000000'
  says: an account holds about 111 million tokens
  for:
  - whose
- id: holder-1-code
  code: '0xe56955435033d3a1f51d95333ef81a00954bbf87'
  is: empty
  says: this holder's account has no code
  for:
  - whose
- id: holder-1-nonce
  call: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  fn: nonces(address)(uint256)
  args:
  - '0xE56955435033d3a1f51d95333EF81A00954bBF87'
  is: '0'
  says: this holder has never used permit
  for:
  - notes
- id: no-transfers
  logs: '0x73edf493fbbc0c40eebf63752eb15e4621c1ecef'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba3f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer was logged in the 2,000 blocks to the block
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
- who: r-73edf493, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: the proxy in use runs an ECDSA-only permit or delegateBySig with
    no ERC-1271 path; direct approve or delegate open. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "78ccca457c6ae020975849d3941090049a47d0f12bb20f594676d8cb8b559b9c"
related: []
---

## What happens

MeowMeme sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Nothing pauses permit, and a live owner can upgrade the token.

## Evidence

- [permit](https://etherscan.io/address/0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x1cc680dd076f8a4501847ca1bbfcb43f4be7b8d9#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x73edf493fbbc0c40eebf63752eb15e4621c1ecef#readProxyContract) runs this code; a Uniswap V3 pool holds about 9.33 billion of its 10 billion tokens.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is MeowMeme (OpenZeppelin v5 upgradeable ERC20, Ownable, ERC20Permit, UUPS). permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature. At block 26,438,999 the proxy is initialized (name MeowMeme, owner 0xcf96...8382, an account with an EIP-7702 delegation), totalSupply is about 10 billion tokens, and the Uniswap V3 WETH pool 0xeef1...20c2 holds about 9.33 billion. The owner can upgrade through upgradeToAndCall (UUPSUpgradeable lines 92-95, _authorizeUpgrade onlyOwner in MeowMeme.sol lines 46-50). The top holders read have permit nonce 0, and no Transfer was logged in the 2,000 blocks to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 49-72) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: this address is the initialized proxy (owner set, supply minted); the implementation 0x1cc680dd disables initializers in its constructor and is not the card's address.
- Ruled out: a second signed path: the source has no other recovery than permit; mint is gated by msg.sender against a fixed address, not a signature.
- Ruled out: a closed path: nothing pauses permit, and the owner, an account with an EIP-7702 delegation, can upgrade the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
