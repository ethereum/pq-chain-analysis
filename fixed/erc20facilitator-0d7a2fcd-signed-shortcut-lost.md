---
id: erc20facilitator-0d7a2fcd-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose relayed token transfers with a fee
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  name: ERC20Facilitator
  code: verified
  code_url: https://etherscan.io/address/0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to send their tokens directly, not through the relayed transfers with a fee, once their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 517
  has: address signer = ECDSA.recover(digest, userSignature);
  says: the single transfer with a fee recovers the user's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 518
  has: if (signer != owner) revert InvalidUserSignature();
  says: the call reverts unless the recovered address is the token owner named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-bulk
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  lines:
  - 601
  - 602
  has: address signer = ECDSA.recover(digest, userSignature);
  says: the bulk transfer with a fee makes the same check
  for:
  - notes
- id: recover-p2
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  lines:
  - 740
  - 741
  has: address signer = ECDSA.recover(digest, userSignature);
  says: the Permit2 transfer with a fee makes the same check
  for:
  - notes
- id: recover-p2-bulk
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  lines:
  - 828
  - 829
  has: address signer = ECDSA.recover(digest, userSignature);
  says: the bulk Permit2 transfer with a fee makes the same check
  for:
  - notes
- id: precompile
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - justification
  - what
- id: zero
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery returns address zero and an error
  for:
  - what
- id: relayer-only
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 496
  has: onlyAuthorizedRelayer
  says: the transfer with a fee accepts only an authorized relayer as sender
  for:
  - action
  - evidence-2
  - what
  - justification

- id: relayer-mod
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 91
  has: if (!authorizedRelayers[msg.sender]) revert UnauthorizedRelayer();
  says: any other sender is refused
  for:
  - evidence-2
  - what
- id: relayer-add
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  lines:
  - 166
  - 167
  has: authorizedRelayers[relayer] = true;
  says: the contract's owner approves relayers
  for:
  - evidence-2
  - what
- id: relayer-add-owner
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 166
  has: external onlyOwner
  says: only the contract's owner can approve a relayer
  for:
  - evidence-2
- id: pull
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  lines:
  - 532
  - 533
  has: IERC20Permit(token).transferFrom(owner, to, value);
  says: the tokens and the fee come out of the user's own account
  for:
  - justification
  - what
  - whose
- id: fee
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 533
  has: IERC20Permit(token).transferFrom(owner, feeRecipient, feeAmount);
  says: the fee is taken from the user's tokens
  for:
  - what
- id: owner
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: owner()(address)
  is: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  says: the contract's owner at the block
  for:
  - evidence-3
- id: relayer-live
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  is: true
  says: the contract's owner is itself an authorized relayer at the block
  for:
  - evidence-3
  - what
- id: relayer-eoa
  code: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  is: empty
  says: that relayer is a plain account with no code
  for:
  - evidence-3
- id: relayer-nonce
  nonce: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  is: 981
  says: that relayer has sent 981 transactions
  for:
  - evidence-3
- id: stranger
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: facilitateTransferWithFee(address,address,address,uint256,address,uint256,uint256,uint8,bytes32,bytes32,bytes)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x4c8329ec7c597c156ab1371598e4a4572cfb3bd6'
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x818b8028596230318a80f2bfc3e1b2007a9fd29abd161530f0ddc97d29586e8f0caed075135d9ee5f86855a849ddd9ac467e1f5e558d9f62cf5af4afe69a24ce1c'
  from: '0x4c8329ec7c597c156ab1371598e4a4572cfb3bd6'
  reverts_with: '0x3c20627b'
  says: 'the user who signed cannot send the call itself: UnauthorizedRelayer'
  for:
  - evidence-2
  - what
- id: sig-good
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: facilitateTransferWithFee(address,address,address,uint256,address,uint256,uint256,uint8,bytes32,bytes32,bytes)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x4c8329ec7c597c156ab1371598e4a4572cfb3bd6'
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x818b8028596230318a80f2bfc3e1b2007a9fd29abd161530f0ddc97d29586e8f0caed075135d9ee5f86855a849ddd9ac467e1f5e558d9f62cf5af4afe69a24ce1c'
  from: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  reverts_with: '0xf4d678b8'
  says: from the relayer, a valid signature passes the check; the call stops later at the test user's empty balance
    (InsufficientBalance)
  for:
  - what
  - justification

- id: sig-bad
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: facilitateTransferWithFee(address,address,address,uint256,address,uint256,uint256,uint8,bytes32,bytes32,bytes)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x818b8028596230318a80f2bfc3e1b2007a9fd29abd161530f0ddc97d29586e8f0caed075135d9ee5f86855a849ddd9ac467e1f5e558d9f62cf5af4afe69a24ce1c'
  from: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  reverts_with: '0xe3fb657c'
  says: when the recovered address is not the named user the call reverts with InvalidUserSignature
  for:
  - evidence-1
- id: direct
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x4c8329ec7c597c156ab1371598e4a4572cfb3bd6'
  - 1
  from: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
  is: true
  says: a USDC holder can send its tokens directly, without this contract or a signature check
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - notes
- id: permit2
  call: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  fn: permit2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the contract uses the canonical Permit2
  for:
  - notes
- id: permit2-1271
  bytecode: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  has: 1626ba7e
  says: Permit2's code holds the ERC-1271 selector
  for:
  - notes
- id: fee-recipient
  source: '0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9'
  file: ERC20Facilator2.sol
  line: 533
  has: IERC20Permit(token).transferFrom(owner, feeRecipient, feeAmount);
  says: the fee goes to feeRecipient, passed by the relayer in the call
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d7a2fcd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC20Facilitator relays token transfers with a fee: the token owner signs, and only a relayer approved
    by the contract''s owner can send the call that recovers the signature. A user whose account takes real code
    loses the relayed transfer with a fee and can still transfer directly. PQ-19, INFORMATIONAL, liveness, unfixed:
    no-vouch (15:00 interim); the census said third-party. The refuter agreed and found a second approved relayer,
    a contract that forwards only for its own approved relayers, so users still can''t send the call; no correction
    by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ERC20Facilitator relays token transfers with a fee: the token owner signs, and only a relayer approved by the contract's owner can send the call that r"
  claims: "84f5839af3ebd0e5920a51a8fa8aabac3aec0bd5a9a5e44acff1ba13ffd3fa36"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and can name itself feeRecipient, so it can call the user's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "5ad1ee3ad489640a873ccd53bae80ddfa7210ced78a80d9fbce4aa0b17d9079f"

related: []
---

## What happens

Approved relayers move users' tokens, with a fee, on the users' ECDSA signatures. The relayer earns the fee and can call the signer's wallet first. They can still send tokens directly. The relay is open. An EIP-7702 delegation still works.

## Evidence

- [facilitateTransferWithFee](https://etherscan.io/address/0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9#code) recovers the user's signature with ECDSA and reverts unless it matches the token owner (lines 517-518).
- [onlyAuthorizedRelayer](https://etherscan.io/address/0x0d7a2fcd562a51d024aa8298338f9d5c139d43a9#code) refuses any sender the contract's owner has not approved (lines 90-93, 166-168).
- [The contract's owner](https://etherscan.io/address/0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a) is an approved relayer: a plain account that has sent 981 transactions.

## Reviewer notes

### Mechanism

facilitateTransferWithFee (lines 484-536) is onlyAuthorizedRelayer. It hashes token, to, value, feeRecipient, feeAmount, the user's intent nonce and the deadline (lines 505-516), recovers the signer with ECDSA.recover (line 517) and reverts with InvalidUserSignature unless it is the named token owner (line 518). It makes no external call before that check, so the user's code does not run inside this call first. It then moves value to the recipient and feeAmount to the fee recipient from the user's account (lines 532-533). facilitateBulkTransferWithFee (601-602), facilitateTransferWithPermit2Fee (740-741) and facilitateBulkTransferWithPermit2Fee (828-829) make the same check behind the same relayer guard. ECDSA.recover calls ecrecover and reverts on an empty answer, so under EIP-8151 a user with real code is refused on all four. The relayer sends the call and its side earns the fee paid to feeRecipient it names (the relayer passes feeRecipient and the test names the relayer itself (checks fee-recipient, sig-good)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The user keeps the direct transfer at the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the fee signature: the source uses ECDSA.recover at all four places and the ERC-1271 selector is not in the code.
- Ruled out: the user sending the checking call itself: a call from the signer reverts with UnauthorizedRelayer; only the contract's owner can approve a relayer (line 166).
- Ruled out: a closed path: the owner is an approved relayer at the block, and a call from it with a valid test signature passes the signature check and stops at the test user's empty balance.
- Ruled out: the transfers without a fee: this contract recovers no signature there; the token's permit or Permit2 checks it. Permit2 has an ERC-1271 path, so the card speaks of the transfers with a fee.
- Ruled out: a signature checked later (rated): it is checked in the same call that moves the tokens, and nothing is paid out before.
- Ruled out: a fixed gas amount: ECDSA.sol line 148 calls ecrecover without a gas cap.
- Ruled out: a proxy or unused implementation: the address is not a proxy and has its own owner and an approved relayer.
- Ruled out: not known: the full list of approved relayers (a mapping, and approving one emits no event) and whether any user has used the transfers with a fee.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
