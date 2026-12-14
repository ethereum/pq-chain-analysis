---
id: genericrelayer-0ab19141-signed-shortcut-lost
format: 2
title: Talken relay users whose accounts take real code lose ECDSA-signed requests
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user's account takes real code; the Permit2 variant still accepts that user through
  ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  name: GenericRelayer
  project: talken
  code: verified
  code_url: https://etherscan.io/address/0x0ab19141582801bb7674e1b8c660cfef69fd472a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b72ac1cb423896e372960da7abf1cfb03e74c2d'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Route requests of users whose accounts take real code through the Permit2 variants, which ask their wallets
  via ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 402
  has: address signer = ECDSA.recover(digest, sig.v, sig.r, sig.s);
  says: the relay request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 403
  has: if (signer != req.user) revert InvalidSignature();
  says: the recovered signer must be the user named in the request
  for:
  - evidence-1
  - justification
  - what
- id: recover-lz
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 436
  has: address signer = ECDSA.recover(digest, sig.v, sig.r, sig.s);
  says: sponsored LayerZero requests are recovered with ECDSA too
  for:
  - evidence-1
- id: compare-lz
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 437
  has: if (signer != req.user) revert InvalidSignature();
  says: the sponsored request's signer must be its user
  for:
  - evidence-1
- id: pull
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 171
  has: IERC20(req.tokenIn).safeTransferFrom(req.user, address(this), req.amountIn);
  says: a verified request pulls the user's own tokens
  for:
  - what
- id: relayer
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 127
  has: if (!allowedRelayers[msg.sender]) revert OnlyRelayer();
  says: only allowed relayers submit requests
  for:
  - what
- id: p2-call
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 252
  has: _permit2Pull(req, permit, signature);
  says: the Permit2 variant pulls through Permit2 instead of recovering here
  for:
  - action
  - justification
  - what
- id: p2-user
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  lines:
  - 560
  - 567
  has: req.user,
  says: Permit2 is asked to check the signature of req.user as owner
  for:
  - action
  - justification
  - what
- id: p2-1271
  source: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  line: 43
  has: bytes4 magicValue = IERC1271(claimedSigner).isValidSignature(hash, signature);
  says: Permit2 asks an owner with code through ERC-1271
  for:
  - action
  - justification
  - what
- id: p2-code
  code: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: contract
  says: Permit2 is deployed at the address the relay calls
  for:
  - action
- id: team
  source: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  file: contracts/GenericRelayer.sol
  line: 142
  has: EIP712("Talken Generic Relay", "1")
  says: the verified source names the relay Talken Generic Relay
  for:
  - project
  - what
- id: domain
  call: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Talken Generic Relay
  - '1'
  - '1'
  - '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: on chain the signing domain is Talken Generic Relay
  for:
  - project
- id: paused
  call: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  fn: paused()(bool)
  is: 'false'
  says: the relay is not paused at the block
  for:
  - notes
- id: tx-use
  tx: '0xb444350c39d259196f58426e0dbaaec6cf6fadeb37efaa8449a4841dc917b1a9'
  to: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  ok: true
  says: a relayed request to this contract succeeded
  for:
  - evidence-2
- id: sel-3009
  selector: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  fn: executeGenericWith3009((address,address,uint256,address,bytes32,address,uint256,address,uint256,uint256,address,uint256,uint256),bytes,(uint256,uint256,bytes32,uint8,bytes32,bytes32),(uint256,uint256,bytes32,uint8,bytes32,bytes32),bool,(uint8,bytes32,bytes32))
  says: the running code has the EIP-3009 variant that transaction called
  for:
  - evidence-2
- id: nonce-user
  call: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  fn: nonces(address)(uint256)
  args:
  - '0x9ccb09a3a60df8fdbf6e841ec3e112c3932e3516'
  is: '3'
  says: that user has had three signed requests accepted here
  for:
  - evidence-2
- id: relayer-on
  call: '0x0ab19141582801bb7674e1b8c660cfef69fd472a'
  fn: isRelayer(address)(bool)
  args:
  - '0x33c9c3594768de8cb372a8beb2a4f68186af78a1'
  is: 'true'
  says: the relayer that sent that transaction is still allowed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ab19141, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Talken GenericRelayer: allowed relayers pull a user''s tokens and swap, bridge or send them on the
    user''s ECDSA-signed request; variants 1-3 and the sponsored LayerZero 1-3 require the signature to recover
    to req.user (lines 402-403, 436-437), no ERC-1271 in the relay, while the Permit2 variants still accept wallets
    with code through Permit2''s ERC-1271 check. Nothing is registered or entered, so moved from entry-by-own-signature-only
    to signed-shortcut-lost: PQ-19, INFORMATIONAL. Project talken from the source''s EIP-712 name and eip712Domain()
    on chain. Refuter agreed on every part; it noted the alternative is another signed path, not a plain direct
    call. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: variants 1-3 and sponsored LayerZero recover with ECDSA and require req.user; the Permit2 variants ask Permit2, which checks an owner with code via ERC-1271; not paused, a relayed request succeeded"
  claims: "00b07c633944578ed57ca7a5c49671c1e455cc14b1d35648376352c8ddab2291"
related: []
---

## What happens

Talken's relay lets allowed relayers pull a user's tokens and swap, bridge or send them when that user signs the request with ECDSA. A user whose account takes real code loses those requests; an EIP-7702 delegation keeps working, and the Permit2 variants still accept wallets that answer ERC-1271.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x0ab19141582801bb7674e1b8c660cfef69fd472a#code) recovers the request's signer with ECDSA and reverts unless it equals the user named in the request.
- [A relayed USDC request](https://etherscan.io/tx/0xb444350c39d259196f58426e0dbaaec6cf6fadeb37efaa8449a4841dc917b1a9) by a user's ECDSA signature went through at block 26,420,215.

## Reviewer notes

### Mechanism

GenericRelayer has eight execute functions, all onlyRelayer (line 127) and whenNotPaused. Six of them (executeGeneric, the ERC-2612 and EIP-3009 variants, and their SponsoredLZ twins) call _verifySignature or _verifySponsoredLZSignature: the EIP-712 digest of the request with the user's sequential nonce is recovered with OpenZeppelin ECDSA.recover (lines 402 and 436), the result must equal req.user (lines 403 and 437), and the nonce is incremented; then the user's tokens are pulled (line 171 and similar) and sent to an allowed target or the recipient. Under EIP-8151 a user whose account has real code recovers nothing, so ECDSA.recover reverts and these six paths stop for that user. The two Permit2 variants (executeGenericWithPermit2, executeSponsoredLZWithPermit2) do not recover here: they call Permit2's permitWitnessTransferFrom with req.user as owner (lines 560-567), and Permit2's SignatureVerification asks an owner with code through isValidSignature (lines 26 and 43). At the block the contract is not paused, its owner is a Safe, and the relayer 0x33c9c359 is allowed; the user 0x9ccb09a3 has nonce 3 here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old reading (entry or registration only by one's own signature): the signed request moves the user's tokens in a swap, bridge or transfer, and the Permit2 variants of the same act accept a signer with code through ERC-1271, so this is the signed-shortcut notice.
- Ruled out: an ERC-1271 path in the six ECDSA variants: they call ECDSA.recover only (lines 402 and 436), with no isValidSignature.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses Solidity's ecrecover, which forwards all gas, and the dossier lists no replay of this code.
- Ruled out: a paused or retired contract: paused() is false at the block and the dossier counts 11 transactions in the 90 days to it.
- Ruled out: the tokens' own permit and EIP-3009 checks that some variants call are the tokens' issues, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
