---
id: contract-a8840cf5-signed-shortcut-lost
format: 2
title: D99 holders whose accounts take real code can no longer approve a sweep
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed sweep, and only by moving its account to real code; direct transfers
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  code: bytecode
  code_url: https://etherscan.io/address/0xa8840cf5015a1ec773f91b4d13fa94633c9e4349#code
  copies: 3
  family: dda72a2f868c8b01d26fa7271691280d
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the sweeper submit each holder's sweep signature before that holder's account takes real code, or move
  balances by transfer.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: '60006001600654'
  says: the sweep loop loads the ecrecover precompile address 1 and the sweep message from storage slot 6
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 602081039080840390855afa
  says: the precompile is called with all remaining gas
  for:
  - evidence-1
- id: recover-set
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146135b1576001600760008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: a non-zero recovered address is marked in the swept set at slot 7
  for:
  - evidence-1
  - what
  - whose
- id: sweep-balance
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146135b1576001600760008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff0219169083151502179055506000600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166327e235e383
  says: right after marking it, the code reads the recovered address's balance from the store at slot 4
  for:
  - evidence-1
  - what
  - whose
- id: sweep-zero
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 60008111156135af578084019350600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663e30443bc836000
  says: a positive balance is added to the amount moved and the recovered address's balance is set to zero in the
    store
  for:
  - evidence-1
  - what
  - whose
- id: only-sweeper
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 5b600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461316b57600080fd
  says: the sweep function reverts unless the caller is the sweeper stored at slot 5
  for:
  - evidence-1
  - what
- id: sweeper
  call: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  fn: sweeper()(address)
  is: '0x7e97dBBf5Ea2AaF956f46dFe94AcF23588fd0f81'
  says: the sweeper is set at the block
  for:
  - what
- id: sweepmsg
  storage: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  slot: '6'
  is: '0xcb1a6f228ed3a538b14b7ee7a0091136918d9893af968565509823146c5e83bf'
  says: 'the sweep message is fixed: keccak256 of this address and the word sweep'
  for:
  - what
- id: replay-sel
  selector: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  fn: replaySweep(address[],address)
  says: the code has replaySweep, which sweeps already-recorded holders
  for:
  - action
- id: impl-transfer
  selector: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  fn: transferWithSender(address,address,uint256)
  says: the logic has the transfer the token forwards a holder's direct transfer to
  for:
  - justification
  - what
- id: proxy-transfer
  selector: '0x1efb690e9316e565637da560a2f157150a35294d'
  fn: transfer(address,uint256)
  says: the token has a direct transfer function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-impl
  call: '0x1efb690e9316e565637da560a2f157150a35294d'
  fn: erc20Impl()(address)
  is: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  says: the D99 token runs its logic at this address
  for:
  - evidence-2
  - what
- id: proxy-symbol
  call: '0x1efb690e9316e565637da560a2f157150a35294d'
  fn: symbol()(string)
  is: D99
  says: the token's symbol is D99
  for:
  - what
- id: no-1271
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa8840cf5015a1ec773f91b4d13fa94633c9e4349'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a8840cf5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified logic contract of the D99 token, which calls it directly, not by delegatecall; it keeps
    its own sweeper and sweep state, so the card belongs here. Its sweep, callable only by the sweeper, recovers
    a holder from a fixed sweep message with all gas and empties that holder''s balance; there is no fixed key and
    no ERC-1271 path. If a holder''s account takes real code, the signed sweep stops, but holders can still transfer
    directly: PQ-19 signed-shortcut-lost, INFORMATIONAL (was HIGH). The refuter agreed; it noted the action asks
    holders, not the team, to act, which is not an error for a migration notice. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, recover-set and sweep-balance show the sweeper-only sweep recovers holders by ecrecover; proxy-transfer and impl-transfer show direct transfers need no signature"
  claims: "6616c1676c01da9694fa8f091cacb6e0307d15fd311a01140b0a720d7656df6a"
related: []
---

## What happens

This is the logic of the D99 token: its sweeper can move a holder's whole balance once the holder has signed a fixed sweep message with ECDSA. A holder whose account takes real code can no longer give that signature; an EIP-7702 delegation still works, and direct transfers stay open.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa8840cf5015a1ec773f91b4d13fa94633c9e4349#code) recovers each signer of the sweep message with ecrecover and moves that signer's balance; only the sweeper may call it.
- The [D99 token](https://etherscan.io/address/0x1efb690e9316e565637da560a2f157150a35294d#code) runs its logic at this address and has a transfer function that needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The D99 token proxy 0x1efb...294d and its store 0x613e...fd1f both point their erc20Impl() here. The function with selector b7279ca6 (enableSweep(uint8[],bytes32[],bytes32[],address)) first requires the caller to equal storage slot 5 (sweeper, 0x7e97...0f81), a non-zero _to and arrays of equal length. For each signature it calls the ecrecover precompile with all remaining gas over storage slot 6, which equals keccak256(this address, "sweep"). If the recovered address is non-zero, it sets that address in the mapping at slot 7 (swept set), reads its balance from the store (balances, 27e235e3) and, when positive, sets it to zero through setBalance (e30443bc) and adds it to the amount moved to _to. The recovered address is the holder whose balance moves; it is not compared with any stored or fixed key. replaySweep (eb55b2a3) later sweeps already-recorded holders without a signature. The holder keeps its own paths: the proxy's transfer (a9059cbb), which calls transferWithSender (dfe0f0ca) here, and batchTransfer (88d695b2). Under EIP-8151 a holder whose account has real code recovers to nothing and cannot be recorded; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed or stored signer key, the row's earlier claim: the recovered address is the holder itself and is compared only with zero; the completeUnlock selector of the Custodian contract is absent from this code.
- Ruled out: An ERC-1271 path for holders with code: the code holds neither the 1626ba7e nor the 20c13b0b selector.
- Ruled out: A gas amount fixed in the code: the only precompile call passes GAS (all remaining gas) to STATICCALL.
- Ruled out: A signature checked later on chain that another party relied on: the signature is checked in the same call that sweeps, and the holder can move its balance itself until then.
- Ruled out: The other copy of this code family, the AUSD logic 0xc84c961db83f1fc4d0d478a497c77e41103c0c88, has its own card; its bytecode differs from this address's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
