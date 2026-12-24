---
id: delegatedtransfer-526b391f-signed-shortcut-lost
format: 2
title: Delegated token transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the operator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  name: DelegatedTransfer
  code: verified
  code_url: https://etherscan.io/address/0x526b391f9ebe6cd1b70505f04ead465f71fd25f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users whose accounts will take real code to send tokens with the token's own transfer instead of through
  this contract.
evidence_level: source
checks:
- id: gate-erc20
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 52
  has: require(msg.sender == operator, "not operator");
  says: executeERC20Transfer can be sent only by the operator
  for:
  - action
  - evidence-1
  - what
  - justification

- id: gate-eth
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 77
  has: require(msg.sender == operator, "not operator");
  says: executeETHTransfer can be sent only by the operator
  for:
  - notes
- id: gate-call
  call: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  fn: executeERC20Transfer(address,address,address,uint256,uint256,uint256,bytes32,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - 99999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: not operator
  says: a user who sends the call itself is refused
  for:
  - evidence-1
  - what
- id: recover
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 109
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonzero
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 110
  has: require(signer != address(0), "ecrecover failed");
  says: an empty recovery reverts
  for:
  - evidence-2
  - what
- id: cmp-erc20
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  lines:
  - 56
  - 57
  has: require(signer == user, "invalid signature");
  says: the recovered signer must equal the user named in the token transfer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-eth
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  lines:
  - 81
  - 82
  has: require(signer == user, "invalid signature");
  says: the ETH transfer makes the same comparison
  for:
  - notes
- id: pull
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 61
  has: IERC20(token).transferFrom(user, recipient, amount);
  says: the tokens move from the user's own wallet to the recipient; the operator receives nothing
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: token-type
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  lines:
  - 4
  - 7
  has: Minimal ERC20 interface
  says: the token is an ERC-20 token the user holds, which the user can transfer directly
  for:
  - action
  - evidence-3
  - what
- id: operator
  call: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  fn: operator()(address)
  is: '0x54e653617ea3362e95883a2cde3cd884a0c88c10'
  says: the operator at the block
  for:
  - notes
- id: immutable
  source: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  file: DelegatedTransfer.sol
  line: 12
  has: address public immutable operator;
  says: the operator is fixed at deployment
  for:
  - notes
- id: operator-eoa
  code: '0x54e653617ea3362e95883a2cde3cd884a0c88c10'
  is: empty
  says: the operator is a plain account
  for:
  - notes
- id: operator-nonce
  nonce: '0x54e653617ea3362e95883a2cde3cd884a0c88c10'
  is: 33
  says: the operator has sent 33 transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: all-gas
  bytecode: '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x526b391f9ebe6cd1b70505f04ead465f71fd25f9'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-526b391f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DelegatedTransfer: only an immutable operator sends a transfer of a user''s approved tokens on the
    user''s signature; the user can call the token''s own transfer, so the author moved it from PQ-21 to PQ-19 (signed-shortcut-lost),
    as on RescueContract 02cb2029. INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim: only the
    operator can send). Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DelegatedTransfer: only an immutable operator sends a transfer of a user's approved tokens on the user's signature; the user can call the token's own t"
  claims: "2a3f0ca3233606daa593ad6db0f3cf7b4868f0b2b5ab2daff8fdd10227845b5e"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "2c4c2607e15d238b5bda5476743c3fc38efa21a7c53aef1beadca6a48549f7b9"
related: []
---

## What happens

The operator sends a user's approved tokens to a recipient if an ECDSA signature recovers to that user. The operator is a set party that earns nothing; no-vouch stays. The user can still transfer its tokens directly.

## Evidence

- [executeERC20Transfer](https://etherscan.io/address/0x526b391f9ebe6cd1b70505f04ead465f71fd25f9#code) reverts for any caller but the operator, and unless the recovered signer is the named user.
- [The signature check](https://etherscan.io/address/0x526b391f9ebe6cd1b70505f04ead465f71fd25f9#code) calls ecrecover and reverts when it returns nothing.
- [The transfer](https://etherscan.io/address/0x526b391f9ebe6cd1b70505f04ead465f71fd25f9#code) moves ERC-20 tokens from the user's own wallet to the recipient.

## Reviewer notes

### Mechanism

executeERC20Transfer (lines 42-65) requires msg.sender to be the operator, a time limit not yet passed and an unused nonce of the user. It recovers the signer through _recover (lines 93-113), which calls ecrecover and reverts on an empty answer, and requires the signer to equal the user named in the call. It then marks the nonce used and calls transferFrom(user, recipient, amount) on the token. executeETHTransfer (lines 68-90) has the same operator gate and signature check and pays from the contract's own ETH, which is zero at the block. The operator is an immutable set at deployment: a plain account that has sent 33 transactions. A user whose account has real code no longer recovers, so both functions revert for it; an EIP-7702 delegation still recovers. The user cannot send either function, so its wallet code runs first only if the operator calls it. The user's tokens stay in its wallet, and the token's own transfer needs no signature here. The operator sends the call and earns nothing (the operator is paid nothing; tokens move from the user to the recipient (check pull)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: _recover has none (lines 93-113), and the isValidSignature selector is not in the runtime code.
- Ruled out: A direct call on this contract: both transfer functions require the operator (lines 52 and 77), and a call from another account reverts with 'not operator'. The direct path is the token's own transfer.
- Ruled out: Entry by signature: the contract registers nobody and keeps no balance per user; it relays a transfer the user can make itself, so it is a signed shortcut.
- Ruled out: Locked funds: tokens stay in the user's wallet until the call, and the contract holds no ETH at the block.
- Ruled out: A signature relied on earlier and checked later: the signature is checked in the same call that moves the tokens.
- Ruled out: A failure with nobody migrating: the recovery forwards all remaining gas, so no gas amount is fixed in the code.
- Ruled out: A closed path: there is no pause, and the operator is a plain account that has sent transactions, so the path is live at the block. Whether users rely on it is not established: the dossier has no data on use.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
