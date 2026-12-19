---
id: thctoken-37f66f68-rotate-signer-before-migrating
format: 2
title: THC token's signed transfers stop if a signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; a signer can add a new key with addSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  name: THCToken
  code: verified
  code_url: https://etherscan.io/address/0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner before moving a signer's account to real code, then renounce the old
  one.
evidence_level: source
checks:
- id: fn
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  line: 1265
  has: function transferDelegatedWithSign(
  says: the signed transfer function
  for:
  - what
- id: mods
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  lines:
  - 1274
  - 1276
  has: onlyValidSignatureAndData(signature)
  says: the signed transfer requires a valid signer signature over the call, an unused nonce and no pause
  for:
  - what
- id: recover
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  line: 1090
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  line: 1092
  has: return signer != address(0) && isSigner(signer);
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  line: 954
  has: return ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
- id: addsigner
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  lines:
  - 868
  - 869
  has: function addSigner(address account) public onlySigner {
  says: any current signer can add a signer key by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: renounce
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  lines:
  - 872
  - 873
  has: _removeSigner(msg.sender);
  says: a signer can remove its own key
  for:
  - action
- id: transfer
  source: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  file: THCToken.sol
  line: 644
  has: function transfer(address to, uint256 value) public whenNotPaused returns (bool) {
  says: holders can transfer their tokens directly
  for:
  - what
- id: signer1
  call: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  fn: isSigner(address)(bool)
  args:
  - '0xabc5d0721ec65a114bf0bab7cc384b573e6e602e'
  is: true
  says: the deployer holds the signer role at the block
  for:
  - action
  - evidence-2
- id: signer2
  call: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  fn: isSigner(address)(bool)
  args:
  - '0xabcae8eabeb3c8541b4a60c122df2cf18862a97b'
  is: true
  says: the constructor's signer holds the signer role at the block
  for:
  - action
  - evidence-2
- id: code1
  code: '0xabc5d0721ec65a114bf0bab7cc384b573e6e602e'
  is: empty
  says: the deployer signer has no code
  for:
  - evidence-2
- id: code2
  code: '0xabcae8eabeb3c8541b4a60c122df2cf18862a97b'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: added
  logs: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 7913333
  to: 7913333
  count: 2
  says: the deployment added two signer keys
  for:
  - evidence-2
- id: paused
  call: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: self
  call: '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-37f66f68, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: THCToken transferDelegatedWithSign checks a stored signer; signers can addSigner;
    direct transfer stays open. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ba1a0d664d3f3f18c1ad155162094a0bed0fcda6f263365d4d45a161702f7dbf"
related: []
---

## What happens

This token's transferDelegatedWithSign moves a holder's tokens, with a fee to the caller, when one of its stored signer keys has signed the call. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Holders can still transfer directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x37f66f68c03e8f4910aa8205a7b4b091cf2b778f#code) recovers the signature with ecrecover and accepts it only if the address holds the signer role.
- The two [signer](https://etherscan.io/address/0xabcae8eabeb3c8541b4a60c122df2cf18862a97b) keys set at deployment still hold the role and have no code; any signer can add a key with addSigner.

## Reviewer notes

### Mechanism

transferDelegatedWithSign (lines 1265-1293) runs whenNotPaused, isNotUsedNonce(msg.sender, nonce) and onlyValidSignatureAndData(signature). The last hashes this contract, the caller and the calldata without the signature, applies the eth-signed-message prefix, recovers it with ECDSA (recover, ecrecover at line 954) and requires a non-zero address with the signer role (_isValidDataHash, lines 1089-1092). It then moves amount from `from` to `to` and fee from `from` to the caller. The signer role is a stored set: addSigner (line 868, onlySigner, a direct call checked on msg.sender) adds a key, renounceSigner (line 872) lets a signer remove only itself. At block 26,438,999 the contract is not paused; the constructor's SignerAdded logs name the deployer 0xabc5...602e and 0xabca...a97b, both still signers and both without code. Holders keep transfer() (line 644), so nothing is locked if signed transfers stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _isValidDataHash has none (lines 1089-1092).
- Ruled out: a pause that closes the path: paused() is false at the block, and the deployer, a pauser, could change it either way.
- Ruled out: a signature another party already acted on: the signature is an authorisation by the token's own signer keys for the caller; no check shows a party pays for one before it is submitted, so this is read as a notice rather than a rated recheck.
- Ruled out: funds held: the contract holds 0 ETH and 0 of its own token at the block; nothing it holds depends on the path.
- Ruled out: signers added after deployment: only the constructor's SignerAdded logs (block 7,913,333) were read; later additions would need a wider log scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
