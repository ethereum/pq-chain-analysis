---
id: t2brouter-07042134-rotate-signer-before-migrating
format: 2
title: Bridge router stops if its signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  name: T2BRouter
  code: verified
  code_url: https://etherscan.io/address/0x07042134d4dc295cbf3ab08a4a0eff847a528171#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
value:
  usd: 208
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BRouter.sol
  line: 94
  has: address recoveredSigner = ECDSA.recover(
  says: bridgeERC20 recovers the signer of its message with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BRouter.sol
  line: 112
  has: if (signerAddress != recoveredSigner) revert SignerMismatch();
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BRouter.sol
  lines:
  - 144
  - 148
  has: t2bAddress,
  says: bridgeERC20 pulls the tokens from the user's deposit address
  for:
  - what
- id: zero
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, and recover reverts
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BRouter.sol
  lines:
  - 60
  - 62
  has: function setSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/utils/Ownable.sol
  lines:
  - 18
  - 23
  has: if (msg.sender != _owner) {
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  fn: owner()(address)
  is: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  is: 2715
  says: the owner has sent 2,715 transactions
  for:
  - evidence-2
- id: signer
  call: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  fn: signerAddress()(address)
  is: '0xc59e6c029d6d63e123c6ca05ce44c717b0089755'
  says: the stored signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0xc59e6c029d6d63e123c6ca05ce44c717b0089755'
  is: empty
  says: the signer has no code yet
  for:
  - evidence-3
- id: signernonce
  nonce: '0xc59e6c029d6d63e123c6ca05ce44c717b0089755'
  is: 0
  says: the signer key has never sent a transaction itself
  for:
  - notes
- id: used
  call: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  fn: nextNonce(address)(uint256)
  args:
  - '0xc59e6c029d6d63e123c6ca05ce44c717b0089755'
  is: 17866
  says: 17,866 bridge calls signed by this signer passed the nonce check
  for:
  - evidence-3
- id: nominee
  call: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  fn: nominee()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07042134, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: T2B router: bridgeERC20 accepts only a signature recovering to the stored signer (no code); the
    owner (no code, 2,715 txs) can replace it with setSignerAddress, and the bridge path is open (routes 389 and
    416 have verifiers). setBridgeVerifier sets a route''s verifier, not the signer. INFORMATIONAL PQ-17 migration
    notice; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeERC20 reverts unless ECDSA.recover equals signerAddress (src/T2BRouter.sol:94,112); owner-only setSignerAddress (60-62) rotates it; node checks on owner, signer, nonces all ok"
  claims: "fe04612ee3f8c08bd069466c11fb997bf931cb8833b41c1bde3084571829605c"
related: []
---

## What happens

bridgeERC20 bridges tokens parked at a user's deposit address after checking an ECDSA signature from the stored signer. If the signer's account takes real code, each call reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [bridgeERC20](https://etherscan.io/address/0x07042134d4dc295cbf3ab08a4a0eff847a528171#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x07042134d4dc295cbf3ab08a4a0eff847a528171#code) lets the owner, an account without code that has sent 2,715 transactions, replace the signer.
- The stored [signer](https://etherscan.io/address/0xc59e6c029d6d63e123c6ca05ce44c717b0089755) has no code and has signed 17,866 accepted bridge calls here.

## Reviewer notes

### Mechanism

bridgeERC20 (T2BRouter.sol, lines 87-166) hashes this address, the nonce, the chain id, the fee and the bridge data, recovers the signer with OpenZeppelin's ECDSA.recover (line 94), and reverts with SignerMismatch unless it equals signerAddress (line 112). An empty recovery reverts inside the library (ECDSA.sol, lines 152-154). It then checks the signer's nonce, calls the route's verifier, pulls amount plus fee from the user's deposit address (lines 144-148) and calls the Socket gateway. setSignerAddress (lines 60-62, onlyOwner) replaces the signer. At block 26,438,999 the owner is an account without code with 2,715 sent transactions, no nominee is pending, and the signer is an account without code that has never sent a transaction; nextNonce of the signer is 17,866.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code check on the signer: the router's source has none; its only code-length checks are on tokens in the rescue functions (lines 223 and 235).
- Ruled out: a second signed path: bridgeERC20 is the only function that recovers a signature.
- Ruled out: funds-locked: the owner's rescueFromT2BReceiver (lines 228-242) can move tokens a deposit address has approved to the router, without a signature, so the impact is liveness.
- Ruled out: setBridgeVerifier as a way to replace the signer (the old note): it sets the route's verifier contract, not the signer (lines 65-70).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards the gas it needs; the scanner reports no fixed gas constant.
- Ruled out: a fault that breaks with nobody migrating: the dossier lists no replays for this code.
- Ruled out: whose funds the 0.115 ETH held are: the router has no payable function, so how it arrived is not shown; left empty.

### Questions

- The tool's 90-day read finds no call to this address, and the public table's last recovery by it is at block 21,917,067; can a reader confirm with a check at an earlier block (for example nextNonce of the signer already 17,866 at block 22,000,000) so that the card can say it is idle?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
