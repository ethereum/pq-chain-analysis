---
id: contract-1cfd117f-rotate-signer-before-migrating
format: 2
title: Signed token payouts stop if the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfd117f377a23100081f1785ca53a4662b2b990#code
  copies: 1
  admin: '0x7d2a86d97146cbec90cf4d9fdf170a717b708906'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3323
impact: liveness
action: Move ownership to a new key with transferOwnership and acceptOwnership before the owner's account takes
  real code.
evidence_level: bytecode
checks:
- id: selwd
  selector: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  fn: withdraw(address,uint256,bytes)
  says: the contract dispatches withdraw(address,uint256,bytes)
  for:
  - what
- id: selto
  selector: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  fn: transferOwnership(address)
  says: the contract dispatches transferOwnership(address)
  for:
  - action
- id: selao
  selector: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  fn: acceptOwnership()
  says: the contract dispatches acceptOwnership()
  for:
  - action
- id: wdpath
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6000610456848484346105e0565b61045f57600080fd5b600061046c8585346109f9565b9050610476610af6565b60405163a9059cbb60e01b8152336004820152602481018590526000906001600160a01b0387169063a9059cbb90604401602060405180830381600087803b1580156104c157600080fd5b505af11580156104d5573d6000803e3d6000fd5b505050506040513d601f19601f820116820180604052508101906104f99190610e2d565b905080801561052d5750600080546040516001600160a01b03909116913480156108fc02929091818181858888f193505050505b90508061053957600080fd5b600091825260426020526040909120805460ff191682151517905594935050505056
  says: 'withdraw''s whole body: verify, nonce up, token.transfer to caller, ETH to owner; no flag, window or pause'
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6000806105ee8686856109f9565b905060006105fb82610aa3565b6000549091506001600160a01b031661061482876108b7565b6001600160a01b03161497965050505050505056
  says: verify recovers the signer of the prefixed hash and returns whether it equals the owner in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6040805160008152602081018083528b905260ff8316918101919091526060810184905260808101839052929550909350915060019060a0016020604051602081039080840390855afa158015610921573d6000803e3d6000fd5b5050604051601f19015197965050505050505056
  says: recoverSigner calls the ecrecover precompile (address 1) with all remaining gas and returns the recovered
    address
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash is wrapped in the Ethereum signed message prefix before recovery
  for:
  - evidence-1
- id: msghash
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6000806109d3604033610fef565b6001600160a01b03169050600281604081106109f1576109f1611023565b015491505090565b600083833384610a076109c5565b6040516bffffffffffffffffffffffff19606096871b8116602083015260348201959095529290941b90921660548201526068810191909152608881019190915260a801604051602081830303815290604052805190602001209050939250505056
  says: getMessageHash calls getNonce (SLOAD of slot 2 + caller % 64) and hashes token, amount, caller, ETH paid
    and that nonce packed
  for:
  - what
- id: nonceinc
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6000610b03604033610fef565b6001600160a01b03169050600160028260408110610b2357610b23611023565b016000828254610b339190610fc9565b90915550505056
  says: each payout adds one to nonce[caller % 64] (slots 2 to 65), the nonce the signed hash includes
  for:
  - what
- id: setnew
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6000546001600160a01b03163314610a8157600080fd5b600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: transferOwnership requires the caller to be the owner (slot 0) and writes the new owner to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: accept
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b6001546001600160a01b0316331461064057600080fd5b600154600080546040516001600160a01b0393841693909116917f8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e091a360018054600080546001600160a01b03199081166001600160a01b0384161790915516905556
  says: 'acceptOwnership: only the pending owner (slot 1) may call; it moves to slot 0 and slot 1 is cleared'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sendown
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 5b600080546001600160a01b031633146103a157600080fd5b60405163a9059cbb
  says: send(token, to, amount) is owner-only and calls token.transfer
  for:
  - notes
- id: no1271
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - what
- id: no1271b
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 0b135d3f
  absent: true
  says: nor its shifted form, as OpenZeppelin 5.6 compiles it
  for:
  - what
- id: no20c1
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: owner
  call: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  fn: owner()(address)
  is: '0x7d2a86d97146cbec90cf4d9fdf170a717b708906'
  says: the owner whose signature the payouts need, and who can transfer ownership
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x7d2a86d97146cbec90cf4d9fdf170a717b708906'
  is: empty
  says: the owner has no real code at the block, so its signatures count today
  for:
  - evidence-2
  - justification
- id: newowner
  call: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  fn: newOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending at the block
  for:
  - evidence-2
- id: ethcall
  bytecode: '0x1cfd117f377a23100081f1785ca53a4662b2b990'
  has: 3480156108fc02929091818181858888f193505050505b90508061053957600080fd
  says: withdraw sends msg.value to the owner with a 2,300-gas CALL and reverts if it fails
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1cfd117f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''an EIP-7702 delegation keeps working'' is too broad; each payout also sends msg.value
    to the owner with a 2,300-gas call whose failure reverts withdraw, so under a delegation payouts work only if
    the delegate accepts a plain 2,300-gas call; the card should say the signature still counts but the owner''s
    delegated code must accept that call (the card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (candidate): Signed token payouts stop if the owner''s
    account takes real code. The refuter disagreed on the EIP-7702 sentence; after its answer (kept as refute-before-edit.json)
    the card says a delegated owner still signs but must accept the 2,300-gas ETH call, with a bytecode check, and
    backs the nonce in the signed hash; the second card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show withdraw recovers the prefixed hash and compares it with owner (slot 0), with no gating guard; owner rotation is by caller; owner has no code; no ERC-1271; no other card."
  claims: "0a663436785ebfbe486a96e628ec793cb1998155735c38e935d3feaedd89ff47"
related: []
---

## What happens

The contract pays tokens to a caller with the owner's signature over token, amount, caller, ETH paid and nonce; no pause or window gates it. If the owner's account takes real code, its signatures stop counting until ownership moves; an EIP-7702 owner still signs but must accept a 2,300-gas ETH call.

## Evidence

- The [contract code](https://etherscan.io/address/0x1cfd117f377a23100081f1785ca53a4662b2b990#code) recovers the signer with ecrecover and pays out only when it equals the stored owner.
- The [owner](https://etherscan.io/address/0x7d2a86d97146cbec90cf4d9fdf170a717b708906) names a new owner, who accepts; the owner has no real code at the block.

## Reviewer notes

### Mechanism

withdraw(address,uint256,bytes) (payable, no access check) calls verify: it hashes token, amount, caller, msg.value and nonce[caller % 64] packed, applies the Ethereum signed message prefix, recovers the 65-byte signature with ecrecover (all gas forwarded) and requires the result to equal owner (slot 0). It then increments nonce[caller % 64], calls token.transfer(caller, amount), sends msg.value to owner with send (2,300 gas), requires both, and marks the hash in a mapping (slot 0x42) that nothing on the path reads. The owner is set to the deployer in the constructor; transferOwnership (owner only) writes newOwner (slot 1) and acceptOwnership (newOwner only) moves it to slot 0. Both checks use the caller, so an owner whose account already took real code can still rotate by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has neither 0x1626ba7e, nor 0x0b135d3f (the shifted form), nor 0x20c13b0b.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: a direct twin for the buyer: send(address,address,uint256) moves any token, but only the owner can call it; it is the owner's act, not the caller's paid payout.
- Ruled out: an implementation used behind proxies: the constructor sets the owner to the deployer and there is no initializer; the address is called directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
