---
id: contract-64e029d7-rotate-signer-before-migrating
format: 2
title: NFT pool's rarity signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the allowed signer's account takes real code; the factory owner can allow a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  code: bytecode
  code_url: https://etherscan.io/address/0x64e029d770f3b641a31b4880e2cb1323298ae358#code
  copies: 5
  family: 05b297928912012f3a213cb20ffa7bd5
  upgradeable: 'no'
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a new rarity signer with setSignerAllowed before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the pool calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ask-factory
  bytecode: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  has: 632f9c696d60e11b81526001600160a01b0380831660048301529192507f000000000000000000000000e99c2534799ee229d0897b52b285e5bd59efd40090911690635f38d2da90
  says: the recovered address is passed to signerAllowed(address) on the factory 0xe99c2534799ee229d0897b52b285e5bd59efd400
  for:
  - evidence-1
  - justification
  - what
- id: rarity-error
  bytecode: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  has: 5665726966696564204e465420726172697479206572726f72
  says: the pool reverts with 'Verified NFT rarity error' when the factory says no
  for:
  - evidence-1
  - what
- id: factory
  call: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  data: '0xc45a0155'
  is: '0x000000000000000000000000e99c2534799ee229d0897b52b285e5bd59efd400'
  says: the pool's factory is 0xe99c2534799ee229d0897b52b285e5bd59efd400
  for:
  - what
- id: allowed
  call: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  fn: signerAllowed(address)(bool)
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  is: true
  says: the signer recovered in the pool's real transactions is allowed at the block
  for:
  - action
  - evidence-3
- id: allowed-slot
  storage: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  slot: '0x4fa3030806b77080d89cb69c600f5b44b1e8ac118c4fb110dca55e6d904161cf'
  is: 1
  says: signerAllowed is the mapping at slot 8, set for that signer
  for:
  - evidence-3
- id: setter
  bytecode: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  has: 5b6001600160a01b03919091166000908152600860205260409020805460ff1916911515919091179055
  says: setSignerAllowed writes the bool into the slot 8 mapping that signerAllowed reads
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  fn: setSignerAllowed(address,bool)
  says: the factory has setSignerAllowed
  for:
  - evidence-2
- id: only-owner
  bytecode: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  has: 5b6000546001600160a01b03163314
  says: the setter first requires the caller to be the owner stored in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0xe99c2534799ee229d0897b52b285e5bd59efd400'
  slot: '0x0'
  is: '0x000000000000000000000000ace5c0cb3effded6f2154c55f5c3b0b78bd48682'
  says: the factory's owner is 0xace5c0cb3effded6f2154c55f5c3b0b78bd48682
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  nonce: '0xace5c0cb3effded6f2154c55f5c3b0b78bd48682'
  is: 15
  says: the owner has sent transactions, so the key is live
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0x9743e12003f02e5cba390e255d20814867377e90'
  is: empty
  says: the allowed signer has no code today
  for:
  - evidence-3
- id: nft
  call: '0xb39304157227d684f28353fb7a016bd1c685da5f'
  fn: ownerOf(uint256)(address)
  args:
  - 2558
  is: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  says: the pool holds NFT 2558 of its collection
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  is: 13242732039023484
  says: the pool holds 0.0132 ETH
  for:
  - evidence-3
- id: lp
  call: '0x64e029d770f3b641a31b4880e2cb1323298ae358'
  data: '0x389ffd61'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b58cf1cdf119f6d909695707002c42498280c4fd'
  says: the pool's one liquidity provider is 0xb58cf1cdf119f6d909695707002c42498280c4fd, not the factory owner
  for:
  - evidence-3
  - whose
- id: lp-eoa
  code: '0xb58cf1cdf119f6d909695707002c42498280c4fd'
  is: empty
  says: the liquidity provider is a user account
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64e029d7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An NFT pool (unverified): its four signed entry points recover the rarity signer by ECDSA and
    accept it only if the factory 0xe99c2534… lists it in signerAllowed; the factory owner, a live account without
    code, adds keys with setSignerAllowed. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue. All
    32 recoveries in the dossier came from one allowed key with no code; holds one NFT and 0.0132 ETH of its single
    liquidity provider. The refuter agreed; other allowed keys cannot be listed (no event).'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pool bytecode recovers via ecrecover and asks factory signerAllowed, reverting with the rarity error; an eth_call of setSignerAllowed from a stranger reverts with 'Ownable: caller is not the owner'"
  claims: "fc7b9c8bdc9466960771b3e5891d18be940f4afe77b9836344597f91f76113aa"
related: []
---

## What happens

This NFT pool checks a rarity signature on the NFT data it is given: it recovers the signer with ECDSA and reverts unless its factory lists that key as allowed. If that key's account moves to real code, the check fails until the factory owner allows a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0x64e029d770f3b641a31b4880e2cb1323298ae358#code) recovers the signer and asks the factory's signerAllowed; a false answer reverts with "Verified NFT rarity error".
- The [factory](https://etherscan.io/address/0xe99c2534799ee229d0897b52b285e5bd59efd400#code) lets its owner, an account without code, allow or drop a signer with setSignerAllowed.
- The [allowed signer](https://etherscan.io/address/0x9743e12003f02e5cba390e255d20814867377e90) has no code; the pool holds one NFT and 0.013 ETH; its one liquidity provider is a user.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Four external functions (selectors 0x0d154724, 0x14976085, 0x1b13c2b0, 0xb48adafa) each call one internal check (offset 0x2233) right after the reentrancy guard. That check requires the NFT address to be the pool's NFT and the id and rarity arrays to match in length, hashes the data with keccak256(abi.encode(...)), and recovers the signer with OpenZeppelin's ECDSA recover (offset 0x3bb2: s bound, v 27 or 28, STATICCALL to address 1 with all gas; zero address reverts). The recovered address is passed to signerAllowed(address) on the factory 0xe99c2534799ee229d0897b52b285e5bd59efd400, an immutable in the pool's code; false reverts with 'Verified NFT rarity error'. In the factory, signerAllowed reads mapping slot 8; setSignerAllowed(address,bool) writes that mapping after an owner check (slot 0 == CALLER). The owner is an account without code with nonce 15. The signer 0x9743e12003f02e5cba390e255d20814867377e90 is allowed at the block, has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the pool nor the factory contains 0x1626ba7e or 0x20c13b0b.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 gets all remaining gas (GAS before STATICCALL).
- Ruled out: the old note's Aztec committee mechanism: this code is an NFT pool whose signer list sits in its factory; the template does not apply.
- Ruled out: funds stuck behind the signature: withdrawNFT (0x9bdedea5), withdrawFee and withdrawProtocolFee do not call the signature check, whose only four callers are the functions above; whether those paths return the liquidity provider's NFT and ETH alone was not read further.
- Ruled out: other allowed signers: setSignerAllowed emits no event, so other allowed keys cannot be listed without traces; the card names only the one recovered in real transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
