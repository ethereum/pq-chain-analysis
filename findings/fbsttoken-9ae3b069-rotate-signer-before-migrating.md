---
id: fbsttoken-9ae3b069-rotate-signer-before-migrating
format: 2
title: FBST gift claims stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account, which has no code now, moves to real code; the owner can
  replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  name: FBSTToken
  code: verified
  code_url: https://etherscan.io/address/0x9ae3b0699b543fb1c0979194a3454507dd959e11#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99423e34256c44f8e6af6d123d1fa3cf1f034a35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the key with setFoundationSigner before its account moves to real code; decentralize() removes that
  option.
evidence_level: source
checks:
- id: recover
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  lines:
  - 158
  - 161
  has: ethSignedMessageHash.recover(signature) == foundationSigner
  says: claimGift accepts a claim only when the recovered signer equals the stored foundationSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: '@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all gas forwarded, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: amount
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  line: 18
  has: uint256 public constant CLAIM_AMOUNT     = 5_000          * 1e18;
  says: a claim is 5,000 FBST
  for:
  - what
- id: transfer
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  lines:
  - 163
  - 167
  has: _transfer(address(this), msg.sender, CLAIM_AMOUNT);
  says: after the check the contract marks the claim and sends 5,000 FBST from its own balance to the caller
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  lines:
  - 83
  - 87
  has: foundationSigner = _signer;
  says: setFoundationSigner, onlyActiveOwner, replaces the stored signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  lines:
  - 75
  - 79
  has: require(!decentralized,      "Contract is decentralized");
  says: onlyActiveOwner needs decentralized false and the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: decentralize
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  lines:
  - 129
  - 133
  has: renounceOwnership();
  says: decentralize() sets decentralized and renounces ownership, which ends every way to replace the key
  for:
  - action
  - evidence-2
- id: backend
  source: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  file: FBSTjunesseptest.sol
  line: 145
  has: Backend signs the message to authorize.
  says: the source comment says the team's backend signs claims
  for:
  - action
- id: owner
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: owner()(address)
  is: '0x99423e34256c44f8e6af6d123d1fa3cf1f034a35'
  says: the owner that can call setFoundationSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x99423e34256c44f8e6af6d123d1fa3cf1f034a35'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not real code, so its key still sends transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: decent
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: decentralized()(bool)
  is: false
  says: decentralize() has not been called, so onlyActiveOwner functions are still open
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: foundationSigner()(address)
  is: '0x23e6770a55a131eca8af07d92e25c96f7bd5c5fa'
  says: the key whose signature claimGift accepts at the block
  for:
  - evidence-1
  - justification
- id: signercode
  code: '0x23e6770a55a131eca8af07d92e25c96f7bd5c5fa'
  is: empty
  says: the signer key's account has no code at the block, so its signatures recover today
  for:
  - justification
- id: gifting
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: giftingEnabled()(bool)
  is: true
  says: gift claims are enabled at the block
  for:
  - what
- id: paused
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: vault
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: giftingVault()(uint256)
  is: 49990422162000000000000000000
  says: about 50 billion FBST of gift allocation is left, far above one 5,000 FBST claim
  for:
  - what
- id: held
  call: '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ae3b0699b543fb1c0979194a3454507dd959e11'
  is: 74990422142000000000000000000
  says: the contract holds about 75 billion of its own FBST, enough to pay claims
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ae3b069, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FBST gift claims pay out only on an ECDSA signature from the stored foundation signer; claims
    are open at the block, and the owner, an account with an EIP-7702 delegation, can replace the key with setFoundationSigner
    while the contract is not decentralized. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The
    refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimGift compares ECDSA with foundationSigner (recover, ecdsa); claims open (gifting, paused, vault); owner-only setter while not decentralized (setter, guard, decent)"
  claims: "d0462f9cb7b3573375970d2ab29b6dc8d0f9fcf1cb3251f09e05d3e4b17526f5"
related: []
---

## What happens

This token pays 5,000 FBST to a wallet that claims a gift signed by its stored signer key. Claims are open: gifting is on, the token is not paused and about 50 billion FBST is left. If that key's account takes real code, claims stop until the owner sets a new key; an EIP-7702 delegation still works.

## Evidence

- [claimGift](https://etherscan.io/address/0x9ae3b0699b543fb1c0979194a3454507dd959e11#code) pays a claim only when the signature recovers to the stored foundationSigner.
- setFoundationSigner lets the [owner](https://etherscan.io/address/0x99423e34256c44f8e6af6d123d1fa3cf1f034a35), an account with an EIP-7702 delegation, replace the key; decentralize() was not called.

## Reviewer notes

### Mechanism

claimGift(bytes) (nonReentrant, whenNotPaused) requires giftingEnabled, that the caller has not claimed, and giftingVault >= CLAIM_AMOUNT (5,000 FBST). It hashes (msg.sender, this contract, chainid), wraps it as an eth_sign message, recovers the signer with OpenZeppelin 5.0.2 ECDSA.recover (the ecrecover precompile, all gas forwarded) and requires it to equal the stored foundationSigner (0x23e6770a55a131eca8af07d92e25c96f7bd5c5fa, no code at the block). It then marks the caller as claimed, lowers giftingVault, adds to giftedAmount and transfers 5,000 FBST from the contract's own balance (74,990,422,142 FBST at the block; giftingVault 49,990,422,162 FBST). foundationSigner is replaced by setFoundationSigner, guarded by onlyActiveOwner: decentralized must be false (it is) and msg.sender must be owner(). The owner, 0x99423e34256c44f8e6af6d123d1fa3cf1f034a35, holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b: it is an account whose own key still sends transactions, so it can call the setter directly; the check is on msg.sender, so the owner's own migration does not stop it. Whether the delegate code also lets other parties act for the owner was not read and the card does not claim who else can. decentralize() sets decentralized and renounces ownership, after which no function can replace the key and the contract is not upgradeable. The source comment says the backend signs the claim message.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimGift has none; it compares the ECDSA result with foundationSigner only.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replays.
- Ruled out: a direct path for the same act: adminGrant (owner only) moves gift tokens without a signature, but it is the owner's grant, not the claimant's own claim.
- Ruled out: a dead owner or a closed path: the owner is live (an account with a delegation, not real code), decentralized is false, gifting is on, not paused, and gift allocation and balance are far above 5,000 FBST.
- Ruled out: a signer already broken: foundationSigner has no code at the block, so its signatures recover today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
