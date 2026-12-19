---
id: contract-2b5161ca-rotate-signer-before-migrating
format: 2
title: Offer signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can still replace the signer then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2b5161ca90d6e17fe1b3d49d080cf909b292148f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: signerload
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 600660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166001
  says: the signed function loads the signer from slot 6 and sets up a call to the ecrecover precompile (address
    1)
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16141515610f25
  says: the recovered address is compared with the stored signer; on mismatch it jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: siginvalid
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 7f5349475f494e56414c4944
  says: the revert reason after a mismatch is SIG_INVALID
  for:
  - evidence-1
  - what
- id: role
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 610a9f81336112ba56
  says: the signed function passes the caller to the role check
  for:
  - what
  - whose
- id: rolecall
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 5b600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16637026fe9c
  says: the role check calls checkRole(string,address) on the access contract in slot 1
  for:
  - what
- id: pull
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 6315dacbea823330
  says: each listed asset is moved with transferFrom(address,address,address,uint256) from the caller to this contract
  for:
  - what
- id: ethpay
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 3373ffffffffffffffffffffffffffffffffffffffff166108fc829081150290604051600060405180830381858888f1
  says: an ETH payment goes to the caller by a 2,300-gas transfer from the contract's balance
  for:
  - what
  - whose
- id: tokenpay
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 6323b872dd600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1633
  says: a token payment is transferFrom from the address in slot 4 to the caller
  for:
  - what
- id: setsigner
  bytecode: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  has: 3373ffffffffffffffffffffffffffffffffffffffff1614151561110757600080fd5b80600660006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner reverts unless the caller is the owner, then writes the new signer to slot 6
  for:
  - action
  - evidence-2
  - justification
- id: selsetsigner
  selector: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - evidence-2
- id: owner
  call: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  fn: owner()(address)
  is: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  slot: 6
  is: '0x000000000000000000000000d95a170f3528cbba48ac63788d9b13e98ce800bd'
  says: the signer stored in slot 6 is the owner's account
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  code: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  is: empty
  says: the signer and owner account has no code yet
  for:
  - action
  - what
- id: rbac
  call: '0x12e39721e3727c06ee15ac8111b0b74f75e08153'
  fn: hasRole(string,address)(bool)
  args:
  - user-assets
  - '0xeeaf0b2dbbf6d0a7de0e0668a1c97ba7f3098840'
  is: 'true'
  says: an account that called the signed function still holds the user-assets role
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH, which pays out signed offers
  for:
  - whose
- id: no1271
  selector: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - notes
- id: no1271legacy
  selector: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - notes
- id: failtx
  tx: '0x0517a3fcee50ea90dfb4a444a0d700640948bbd4c5d2a2043d9a0afbdc85f074'
  to: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  ok: false
  says: a call of the signed function in January 2019 reverted (SIG_INVALID)
  for:
  - notes
- id: nolog
  logs: '0x2b5161ca90d6e17fe1b3d49d080cf909b292148f'
  topic: '0x71d0e1006b689c76bb0e6df7a15bb5920cdc58719e9d435cf3a5d49ad1be487e'
  from: 7069300
  to: 7071200
  count: 0
  says: no trade event in the window of the January 2019 calls
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-2b5161ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified offer payer: pays role holders only for offers signed by the stored signer; the owner
    (same EOA) can replace it with setSigner. PQ-17 migration notice, INFORMATIONAL from LOW; bytecode evidence,
    candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the recovery with slot 6 signer, reverts SIG_INVALID; setSigner owner-only; owner and signer one EOA"
  claims: "363fbc03ac66aa1ad2db8c0de921a9563c4aa647b9e93de00e53777c92a19e1c"
related: []
---

## What happens

This contract takes assets from a caller that holds an access role and pays it ETH or tokens, only for an offer signed by one stored signer key. If that key's account takes real code, signed offers stop working; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x2b5161ca90d6e17fe1b3d49d080cf909b292148f#code) recovers the offer signature with ecrecover and reverts with SIG_INVALID unless it is the stored signer.
- The [code](https://etherscan.io/address/0x2b5161ca90d6e17fe1b3d49d080cf909b292148f#code) lets the owner replace the signer with setSigner; one account is both owner and signer.

## Reviewer notes

### Mechanism

Selector 0x664daf9c first calls checkRole on the access contract in slot 1 for the caller (the role name is the string in slot 2, user-assets), checks array lengths and a deadline, hashes the offer with sha256, marks it used, then recovers the signer from the Ethereum-signed-message hash with ecrecover (CALL to address 1 with all gas) and compares it with slot 6, reverting SIG_INVALID on mismatch. It then pulls each listed asset from the caller to itself through the transfer proxy in slot 7 (transferFrom(address,address,address,uint256)) and pays the caller: ETH by a 2,300-gas transfer from its own balance, or a token by transferFrom from the address in slot 4. setSigner (0x6c19e783) is owner-only (slot 0, checked against msg.sender) and writes slot 6. Owner and signer are the same account, which has no code, so the owner can still call setSigner after the account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a direct path: no function pays out or pulls assets without the signer's signature; the owner functions only set addresses and strings.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before CALL).
- Ruled out: copies: the dossier lists no other address running this code.
- Ruled out: a call in January 2019 reverted with SIG_INVALID, and no trade event was logged between blocks 7,069,300 and 7,071,200; whether the signed path ever succeeded is not established.

### Questions

- Which team runs this contract? No verified source, team page or chain record read here names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
