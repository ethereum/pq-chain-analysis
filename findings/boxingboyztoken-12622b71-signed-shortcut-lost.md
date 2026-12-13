---
id: boxingboyztoken-12622b71-signed-shortcut-lost
format: 2
title: Holders lose this token's relayed path if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: the signed path stops for accounts that take real code and the direct call stays
  open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  name: BoxingBoyzToken
  code: verified
  code_url: https://etherscan.io/address/0x12622b71aa62a595be0f65009264de3fe3dbc7aa#code
  copies: 4
  family: b2708c6ca1d934c222fbc43d66b42473
  upgradeable: 'no'
  admin: '0xa1077c7987d452f247239a26049f5e5aca8a2a70'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell holders to keep calling the token directly, or through an EIP-7702 delegation, once their account takes
  real code.
evidence_level: source
checks:
- id: meta-entry
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: 'the relayed-call entry is public: it takes the user''s address, the function to run and that user''s signature'
  for:
  - what
- id: meta-verify
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer == ecrecover(
  says: the relay accepts the call only when the recovered signer equals the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: meta-relay
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a passing check the relay calls the token itself with the signed function and the user's address appended
  for:
  - what
- id: ctx-user
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: ContentMixin.sol
  lines:
  - 10
  - 19
  has: if (msg.sender == address(this))
  says: when the token is its own caller it reads the user's address from the end of the calldata, so the signed
    function runs as that user
  for:
  - what
- id: direct-transfer
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: ERC721.sol
  lines:
  - 152
  - 161
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom takes no signature; the caller's own ownership or approval is enough
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  file: ERC721.sol
  lines:
  - 135
  - 140
  has: function setApprovalForAll(address operator, bool approved) public virtual override
  says: setApprovalForAll takes no signature either
  for:
  - evidence-2
  - what
- id: domain
  call: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  fn: getDomainSeperator()(bytes32)
  is: '0xfd53fa67c975f4f78f547f5877e04ad166c28513031a749ad849e4a847828e31'
  says: 'the relay''s EIP-712 signing domain is set at the block: the relayed path is live'
  for:
  - what
- id: holders
  call: '0x12622b71aa62a595be0f65009264de3fe3dbc7aa'
  fn: totalSupply()(uint256)
  is: 5008
  says: '5,008 tokens exist at the block: the token''s holders are the people this path serves'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12622b71, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoxingBoyzToken, an ERC-721 with a native meta-transaction relay (verified source): the relayed
    call requires the holder''s ECDSA signature to recover to the user named in the call (NativeMetaTransaction.sol
    lines 96-104), with no ERC-1271 selector, while transferFrom and setApprovalForAll stay open by direct call
    (ERC721.sol lines 135-161) - the PQ-19 shape, INFORMATIONAL (the row was LOW): a holder whose account takes
    real code loses the relayed path while transfers and approvals keep working; a delegation keeps verifying; nothing
    is locked. The relay is live: the domain separator is set and totalSupply is 5,008, but the two-week trace window
    shows no recovery by this code, so the notice rests on the live, reachable path rather than observed use. Refuter
    agreed with no objections (13 finding attempts); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: executeMetaTransaction is public and requires the relayed call's recovered signer to equal the user named in the call (source lines 96-104 re-read, the EIP-712 digest over the token as verifying contract and the user's nonce), with no ERC-1271 selector in the code, while transferFrom, approve and setApprovalForAll stay open by direct call (ERC721.sol lines 111-161) - the PQ-19 shape: a holder whose account takes real code fails the equality and loses the relayed path, a delegation still recovers, nothing is locked. The domain is set and totalSupply is 5,008, so the relayed path is live; the two-week trace window showing no recovery by this code is stated, and the notice rests on the live, reachable path as the card says. INFORMATIONAL fits. whose left unset is honest. No other card covers this address."
  claims: "3b1e05cf3279d45e7e5f24ccf645068b9f1255172f2223ad6fc922cbd1850115"
related: []
---

## What happens

The token accepts a relayed call that carries the holder's signature and runs the signed function as the holder. A user whose account takes real code fails that check and loses the signed path; an EIP-7702 delegation still works. Direct calls still do the same acts; nothing is locked.

## Evidence

- The [token's code](https://etherscan.io/address/0x12622b71aa62a595be0f65009264de3fe3dbc7aa#code) requires the relayed call's recovered signer to equal the user named in the call.
- The same [code](https://etherscan.io/address/0x12622b71aa62a595be0f65009264de3fe3dbc7aa#code) takes transfers and approvals by direct call, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) is public: it builds the message from the user's current nonce (nonces[userAddress]), the user address named in the call and the function bytes, and requires verify(userAddress, ...) (lines 46-49). verify (lines 96-104) requires the signer to be non-zero and equal to ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), v, r, s), an EIP-712 signature with the token as the verifying contract; on success the user's nonce is bumped and the token calls itself with the signed function bytes and the user's address appended (lines 60-64). _msgSender() (ContextMixin, lines 10-19) reads that appended address whenever the token is its own caller, so the signed function runs with the holder as msg.sender. Under the change, ecrecover returns nothing when the recovered account holds real code, so the equality fails and the require reverts: the relayed path stops for that holder, while an EIP-7702 delegation still recovers. The token's transferFrom, approve and setApprovalForAll (ERC721.sol, lines 111-161) are public and ask only the caller's ownership or approval, so the same acts stay open by a direct call. The EIP-712 domain is set at the block, so the relayed path is live; the only other guards on it are the per-user nonce and the relayed function's own ownership checks.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for signers whose accounts have code: verify() only compares the ecrecover result with the user named in the call (lines 96-104); nothing asks the account itself.
- Ruled out: A fixed gas amount on the recovery: the source sets no gas constant on the ecrecover call and the relay forwards all gas, so this is not a gas-price fault.
- Ruled out: A stored signer key the change could strand: the compared address is always the user named in the call; the contract's owner key takes no part in the relay.
- Ruled out: Three more addresses run this code (the study counts 4 in the family); this card covers this address alone, which the study's table shows called 14 times in the 90 days to the block.
- Ruled out: A second, signature-free shortcut beside the relay: an owner's OpenSea proxy is whitelisted in isApprovedForAll (BoxingBoyzToken.sol, lines 116-122); it reads no signature and the change does not touch it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
