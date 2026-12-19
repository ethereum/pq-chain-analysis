---
id: contract-d786e7e7-rotate-signer-before-migrating
format: 2
title: Owner must set a new signing key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed orders stop working if the owner's account takes real code; the owner can install a new owner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  code: bytecode
  code_url: https://etherscan.io/address/0xd786e7e7f6cfee69ea994f560c09ff9f23822958#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Owner: call setOwner with a key that will keep signing before moving the owner''s account to real code.'
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x600080600161125e87613971565b6040805160008152602081018083529290925260ff861690820152606081018790526080810186905260a0016020604051602081039080840390855afa1580156112ac573d6000803e3d6000fd5b5050604051601f1901516000546001600160a01b03918216911614'
  says: the check pushes address 1, hashes the order, staticcalls with a digest and v, r, s, and compares the result
    with slot 0
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x8635148015611ab35750611aad86868686611250565b15156001145b15611b4757'
  says: the signed path requires the order's first word to match the counter and the owner-signature check to pass,
    else it reverts
  for:
  - what
- id: run
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x5b6001600160a01b031634611adf604089018961438c565b604051611aed929190614224565b60006040518083038185875af1'
  says: after the check, the contract calls an address from the order with the order's data and the sent ETH
  for:
  - what
- id: setowner
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x5b600080546001600160a01b0316331480610c4257503330145b610c5e5760405162461bcd60e51b8152600401610754906142da565b50600080546001600160a01b0383166001600160a01b0319909116179055'
  says: setOwner needs caller == slot 0 or the contract itself, then overwrites slot 0 with the new address
  for:
  - action
  - evidence-2
  - justification
- id: routeb
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x5b3480156102a157600080fd5b506102606102b0366004613d31565b610c2956'
  says: the code at 0x0295 reads setOwner's argument and jumps to the body at 0x0c29
  for:
  - action
  - evidence-2
- id: route
  bytecode: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  has: '0x6313af40351461029557'
  says: selector 0x13af4035 (setOwner(address)) is routed to the code at 0x0295
  for:
  - action
  - evidence-2
- id: owner
  storage: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  slot: '0x0'
  is: '0x87549bda26c015e15fb3dd83aa34723a70d43ca7'
  says: storage slot 0, the signer the check compares with, holds the owner address
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: ownercode
  code: '0x87549bda26c015e15fb3dd83aa34723a70d43ca7'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
  - evidence-1
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  is: '321660413159220'
  says: the contract holds 0.00032 ETH
  for:
  - notes
- id: no1271a
  selector: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - notes
- id: no1271b
  selector: '0xd786e7e7f6cfee69ea994f560c09ff9f23822958'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d786e7e7, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: activity: 0 txs in 90 days and $0.58 held; near-dormant, not a defect of the card (the card was
    edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified signed-order relay (18,042 bytes, no proxy; owner in slot 0 a plain account with 1,022
    transactions; holds about 0.00032 ETH): function 0xb884495d runs a CALL the order describes when the EIP-712
    order carries a signature recovering to the stored owner (ecrecover, all gas forwarded); no ERC-1271 selector;
    setOwner replaces the owner: INFORMATIONAL PQ-17 notice, candidate (unverified, read from bytecode). Refuter
    agreed; its one remark (near-dormant: 0 transactions in 90 days, about 0.58 USD) is the state the card''s header
    shows. My correction: whose set to null: the card said the operator''s own money, backed only by the owner and
    the balance, which do not show whose it is (as the verifier required on earlier cards). Refuter disassembled
    all 23 owner-only sites: fixed selectors only, no generic call, so no direct twin of the signed relay (PQ-17
    not PQ-19).'
related: []
---

## What happens

This contract runs a call that a signed order describes, when the order carries the owner's ECDSA signature. It recovers the signer with ecrecover and compares it with the stored owner. An owner account that moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xd786e7e7f6cfee69ea994f560c09ff9f23822958#code) recovers the signature with ecrecover and compares it with the owner in storage slot 0, an account with no code.
- [setOwner](https://etherscan.io/address/0xd786e7e7f6cfee69ea994f560c09ff9f23822958#code) replaces the owner when the current owner, or the contract itself, calls it.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. Function b884495d (payable) bumps a counter in slot 7, requires the order's first word to equal the old counter and the owner-signature check to pass, then CALLs an address taken from the order with the order's data and msg.value (0x1a7e-0x1afa). The check (0x1250) hashes the order with a stored domain separator (slot 8) into an EIP-712 digest (0x3971), staticcalls the precompile at address 1 with that digest and v,r,s, and returns whether the recovered address equals slot 0 (0x1251-0x12c7). Slot 0 holds the owner. setOwner (13af4035, body 0xc29) requires caller == slot 0 or caller == this, then overwrites slot 0. Owner at the block is an account with no code. The contract holds 0.00032 ETH; the dossier shows no call to it in the 90 days to the block (a lead, not a check).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (final 0x1626ba7e, legacy 0x20c13b0b) is in the code, and the only recovery is the precompile call at 0x129b.
- Ruled out: the key unset: slot 0 holds a live account (nonce 1,022, no code), and setOwner is callable by it directly, with no signature.
- Ruled out: a direct path for the same act: the owner-only functions I found (caller == slot 0 or self) do typed calls (approve, transfer, router swaps, ETH sends, setOwner); none forwards caller-chosen data like the signed path does. The disassembly was read by hand, not exhaustively proven.
- Ruled out: a rated issue beside the notice: the only recovery uses the stack's address 1 with the gas the compiler forwards (GAS opcode), not a fixed amount, so no fixed-gas fault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
