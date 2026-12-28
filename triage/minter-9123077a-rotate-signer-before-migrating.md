---
id: minter-9123077a-rotate-signer-before-migrating
format: 2
title: Wrapped UST and LUNA minter stops if its signers move to real code
status: candidate
severity: CRITICAL
justification: Wrapped UST and LUNA mint only on the signers' quorum, and only that quorum changes the signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9123077acafb3d743c68418304b2a11566cc1175'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x9123077acafb3d743c68418304b2a11566cc1175#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Replace any signer key with addSigner and removeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  line: 156
  has: currentSigner = ECDSA.recover(h, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  lines:
  - 161
  - 163
  has: if (!signers[currentSigner]) {
  says: a recovered address that is not a stored signer fails the check
  for:
  - evidence-1
  - what
- id: thresh
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  lines:
  - 167
  - 169
  has: if (_signatures.length < threshold) {
  says: fewer signatures than the threshold fail the check
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: threshold()(uint256)
  is: '2'
  says: two signatures are needed at the block
  for:
  - evidence-1
  - what
- id: mint
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  lines:
  - 116
  - 134
  has: WrappedToken(_token).mint(_to, _amount);
  says: mint calls the wrapped token's mint after verify accepts the signatures
  for:
  - what
- id: tokmint
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/WrappedToken.sol
  line: 21
  has: function mint(address account, uint256 amount) public onlyOwner {
  says: only the wrapped token's owner can mint it
  for:
  - evidence-3
- id: own-ust
  call: '0xa47c8bf37f92abed4a126bda807a7b7498661acd'
  fn: owner()(address)
  is: '0x9123077acafb3d743c68418304b2a11566cc1175'
  says: this minter owns Wrapped UST
  for:
  - evidence-3
  - what
- id: own-luna
  call: '0xd2877702675e6ceb975b4a1dff9fb7baf4c91ea9'
  fn: owner()(address)
  is: '0x9123077acafb3d743c68418304b2a11566cc1175'
  says: this minter owns Wrapped LUNA
  for:
  - evidence-3
  - what
- id: add
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  lines:
  - 76
  - 86
  has: signers[_signer] = true;
  says: addSigner adds a signer when verify accepts the current signers' signatures
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: /Users/yeoyunseog/Workspace/ethereum/shuttle/contracts/contracts/Minter.sol
  lines:
  - 88
  - 98
  has: signers[_signer] = false;
  says: removeSigner removes a signer when verify accepts the current signers' signatures
  for:
  - action
  - evidence-2
  - justification
- id: len65
  source: '0x9123077acafb3d743c68418304b2a11566cc1175'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 28
  - 64
  has: address signer = ecrecover(hash, v, r, s);
  says: recover takes a 65-byte signature and calls ecrecover, with no ERC-1271 path
  for:
  - what
- id: ust-held
  call: '0xa47c8bf37f92abed4a126bda807a7b7498661acd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9123077acafb3d743c68418304b2a11566cc1175'
  is: '489000000000000000000'
  says: the minter holds 489 Wrapped UST
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9123077acafb3d743c68418304b2a11566cc1175'
  is: '0'
  says: the minter holds no ETH
  for:
  - notes
- id: deploy
  tx: '0xd84e3ff7b87d713764826512cdcb73b93435facec2e4f916fed76b0b1f37eee3'
  ok: true
  says: the creation transaction, whose constructor args decode to threshold 2 and three signers
  for:
  - notes
- id: sig1
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: isSigner(address)(bool)
  args:
  - '0xef118eae1df71229e69a34aabc4bb99bcd046ad9'
  is: 'true'
  says: the deployer is still a signer
  for:
  - notes
- id: sig2
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: isSigner(address)(bool)
  args:
  - '0x1774c24da3f5bfbbcce4a3003ea590489ea438e8'
  is: 'true'
  says: the second constructor signer is still a signer
  for:
  - notes
- id: sig3
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: isSigner(address)(bool)
  args:
  - '0x191e80a9ae86d6680cfcf2688d2bde15820f6669'
  is: 'true'
  says: the third constructor signer is still a signer
  for:
  - notes
- id: code1
  code: '0xef118eae1df71229e69a34aabc4bb99bcd046ad9'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: code2
  code: '0x1774c24da3f5bfbbcce4a3003ea590489ea438e8'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: code3
  code: '0x191e80a9ae86d6680cfcf2688d2bde15820f6669'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: nonce-18m
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: nonce()(uint256)
  is: '139037'
  at: 18000000
  says: the nonce at block 18,000,000
  for:
  - what
- id: nonce-now
  call: '0x9123077acafb3d743c68418304b2a11566cc1175'
  fn: nonce()(uint256)
  is: '139037'
  says: the nonce at the pinned block, unchanged since block 18,000,000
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
- who: r-9123077a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the Minter owns Wrapped UST and LUNA and mints them only when at least two
    stored signers sign with plain ECDSA (threshold 2, no ERC-1271); a signer that migrates to real code stops counting,
    and the signer set changes only with the same signatures. Dormant since 2023. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Minter.sol 145-172) needs 2 ECDSA signatures from stored signers; addSigner/removeSigner rotate by signature; node shows minter owns wUST and wLUNA"
  claims: "49c070bc4b92e642fe0d4f2adc45daddda2657a6a1ee800fc29c812618bb9fa1"
related: []
---

## What happens

This contract owns Wrapped UST and Wrapped LUNA and mints them when two stored signers sign with ECDSA. Dormant since 2023 (signing nonce unchanged); two live signers could restart it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x9123077acafb3d743c68418304b2a11566cc1175#code) recovers each signature with ECDSA, accepts only stored signers and needs threshold signatures, which is 2.
- [addSigner and removeSigner](https://etherscan.io/address/0x9123077acafb3d743c68418304b2a11566cc1175#code) change the signer set when the current signers sign the change.
- It is the owner of [Wrapped UST](https://etherscan.io/address/0xa47c8bf37f92abed4a126bda807a7b7498661acd) and [Wrapped LUNA](https://etherscan.io/address/0xd2877702675e6ceb975b4a1dff9fb7baf4c91ea9), which only it can mint.

## Reviewer notes

### Mechanism

verify (Minter.sol lines 145-172) prefixes the hash as an Ethereum signed message, recovers each signature with OpenZeppelin's ECDSA.recover (65 bytes, plain ecrecover), requires the recovered addresses in ascending order and each in the signers mapping, and needs at least threshold signatures (2 at the block). Every state-changing function calls verify with a hash of the nonce and its arguments: changeThreshold, addSigner, removeSigner, collectOwnership (hands a token's ownership to another address) and mint, which calls WrappedToken.mint (onlyOwner). The contract is the owner of Wrapped UST and Wrapped LUNA. A signer whose account takes real code no longer recovers under EIP-8151; if fewer than threshold ECDSA signers remain, minting and every change to the set stop. The creation transaction 0xd84e3ff7…eee3 set threshold 2, nonce 1 and three signers: 0xef118eae…6ad9 (the deployer), 0x1774c24d…38e8 and 0x191e80a9…6669. At the block all three are still signers and none has code; the set can have changed since only through addSigner and removeSigner, which emit no events, so signers added later cannot be listed here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: verify has none, and ECDSA.recover takes exactly 65 bytes and calls ecrecover (ECDSA.sol lines 28 and 64).
- Ruled out: a path without signatures: every state-changing function of Minter calls verify (lines 62-134); the contract has no owner or admin function.
- Ruled out: a proxy: the code has no delegatecall and no upgrade function; the tool reads it as not upgradeable.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all available gas.

### Questions

- Does any transfer from the other chain still wait to be minted here? The signing nonce has not moved since 2023.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: INFORMATIONAL to CRITICAL: users bridging in lose their mint, and only the signers' quorum changes the signers.
- 2026-12-28: pay path read under the lead's rule on #6053 (8156445080): mint takes any caller, so users submit the signatures and it stays out of fixed/.
