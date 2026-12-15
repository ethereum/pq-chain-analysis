---
id: ethbridge-826cdd74-rotate-signer-before-migrating
format: 2
title: Bridge stops if its signer key moves to real code before it is rotated
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner, a live key, can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x826cdd742f81879686a670d5247df471bc58a01b'
  name: EthBridge
  code: verified
  code_url: https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner from the owner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  line: 168
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  line: 178
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: checksig
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  line: 93
  has: return verify(signer, _add, network, _amount, _token, _nonce, _sig );
  says: checkSig verifies against the stored signer
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  lines:
  - 52
  - 55
  has: require(checkSig(msg.sender, _amount, _token, _nonce, _sig));
  says: a deposit needs the signer's signature
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  lines:
  - 68
  - 73
  has: require(checkSig(msg.sender, _amount, _txnNonce, _nonce, _sig), "Faild Verify Signature");
  says: a withdrawal needs the signer's signature before the token transfer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x826cdd742f81879686a670d5247df471bc58a01b'
  file: contracts/EthBridge.sol
  lines:
  - 47
  - 50
  has: function setSigner(address _signer) onlyOwner public returns (bool){
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcall
  call: '0x826cdd742f81879686a670d5247df471bc58a01b'
  fn: setSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24'
  is: true
  says: setSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x826cdd742f81879686a670d5247df471bc58a01b'
  fn: owner()(address)
  is: '0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24'
  says: the owner at the block
  for:
  - evidence-2
- id: ownercode
  code: '0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24'
  is: 298
  says: the owner has sent 298 transactions
  for:
  - evidence-2
  - justification
- id: signer
  storage: '0x826cdd742f81879686a670d5247df471bc58a01b'
  slot: '0x1'
  is: '0x0000000000000000000000008188b26a9e1ae26433e2be75ed81eb68bec60291'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x8188b26a9e1ae26433e2be75ed81eb68bec60291'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: signernonce
  nonce: '0x8188b26a9e1ae26433e2be75ed81eb68bec60291'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: active
  call: '0x826cdd742f81879686a670d5247df471bc58a01b'
  fn: isActive()(bool)
  is: true
  says: the bridge is active at the block
  for:
  - what
- id: token
  storage: '0x826cdd742f81879686a670d5247df471bc58a01b'
  slot: '0x3'
  is: '0x000000000000000000000000ebd880564d73566b7479801ed6c17d1c395decb4'
  says: the bridge's token
  for:
  - what
- id: tokenname
  call: '0xebd880564d73566b7479801ed6c17d1c395decb4'
  fn: name()(string)
  is: E$P Token
  says: the token's name
  for:
  - what
- id: decimals
  call: '0xebd880564d73566b7479801ed6c17d1c395decb4'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: held
  call: '0xebd880564d73566b7479801ed6c17d1c395decb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x826cdd742f81879686a670d5247df471bc58a01b'
  is: 29678882569472163483881462518
  says: the bridge holds about 29.7 billion E$P
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-826cdd74, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): E$P bridge deposits and withdrawals need an ECDSA signature
    from the signer in slot 1; the owner (keyless, 298 txs) can setSigner, passing at the block, and can already
    cancel any withdrawal voucher (secureNonce), so not a rated PQ-15. Holds about 29.7 billion unpriced E$P; whose
    not established. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "6d6faf40076bf6dbf33b224867dcbffde3f305b3232a438d9c503cfdd89ecd7a"
related: []
---

## What happens

This bridge lets users deposit and withdraw E$P Token only with an ECDSA signature from one stored signer key. It is active and holds about 29.7 billion E$P. If the signer's account takes real code, both stop until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [depostToBridge and withdrawFromBridge](https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code) require a signature that ecrecover maps to the stored signer.
- [setSigner](https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code) lets the [owner](https://etherscan.io/address/0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24), an account without code that has sent 298 transactions, replace the signer.

## Reviewer notes

### Mechanism

depostToBridge (line 55) and withdrawFromBridge (line 71) call checkSig, which passes the stored signer (slot 1) to verify (line 93). verify hashes network, caller, amount, message and nonce with the Ethereum signed-message prefix, recovers it with ecrecover (line 178) and compares the result with the signer (line 168); there is no ERC-1271 path. setSigner (lines 47-50, onlyOwner) replaces the signer. At the block the bridge is active (isActive true), the signer 0x8188...0291 is an account without code that has sent no transaction, and the owner 0x3fb4...fc24 is an account without code with nonce 298; a call of setSigner from the owner returns true and from the signer reverts. The owner can also sweep the token balance (llif, lines 213-216) and mark any withdrawal nonce used (secureNonce, lines 82-85).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verify (lines 156-169) only compares the ecrecover result with the stored signer.
- Ruled out: a rated finding for a withdrawal signature another party relied on: the signature is checked in the same call that pays it, and the owner can already cancel any withdrawal nonce (secureNonce, lines 82-85) and sweep the tokens (llif, lines 213-216) without the signer migrating.
- Ruled out: an unset or code-holding signer: slot 1 holds 0x8188b26a9e1ae26433e2be75ed81eb68bec60291, an account with no code.
- Ruled out: a dead owner: owner() is an account without code that has sent 298 transactions, and setSigner from it succeeds at the block.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call in Solidity 0.8, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
