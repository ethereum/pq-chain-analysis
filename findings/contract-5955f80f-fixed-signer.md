---
id: contract-5955f80f-fixed-signer
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  code: bytecode
  code_url: https://etherscan.io/address/0x5955f80f7def9bd076cf099299790eb32b7983dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: self-code
  code: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  is: contract
  bytes: 3018
  says: the address runs 3,018 bytes of code
  for:
  - notes
- id: dispatch
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 60806040526004361061007f5760003560e01c806356c91c6f1161004e57806356c91c6f146102925780638da5cb5b146102b257806395d89b41146102ec578063b07c411f14610301576100be565b806306fdde031461020857806318160ddd14610233578063313ce5671461025657806354fd4d501461027d576100be56
  says: 'the dispatcher lists eight functions: withdraw, owner, symbol, used, name, totalSupply, decimals and version;
    none of them writes the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-rec
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 600080546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() reads slots 0, 2 and 1, zeroes the output word, and recovers a constant hash with them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fb-caller
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 606187013560601c33811461037357
  says: the fallback's check takes the executor from calldata and requires it to be the caller
  for:
  - what
- id: fb-zero
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: '60405160008152602001604052'
  says: the signature checks zero the precompile's output word first, so an empty answer reads as zero
  for:
  - what
- id: fb-cmp
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff161461
  says: the recovered word is compared with owner()
  for:
  - what
- id: fb-call
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 6000604051808303816000865af1
  says: the fallback calls each target named in the signed list with all gas
  for:
  - what
- id: wd-send
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 73ffffffffffffffffffffffffffffffffffffffff164760405160006040518083038185875af1
  says: withdraw sends the whole ETH balance to owner()
  for:
  - action
  - what
  - whose
- id: sel-withdraw
  selector: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  fn: withdraw(bytes32,bytes32,uint8,bytes32,address)
  says: the code has withdraw
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 check
  for:
  - notes
- id: owner
  call: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner recovered from the stored signature
  for:
  - evidence-1
  - what
  - whose
- id: slot0
  storage: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  slot: '0x0'
  is: '0x1b'
  says: slot 0 holds the stored signature's v, 27, which the simulation replaces
  for:
  - evidence-1
  - what
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner is a plain key with no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner key has sent 3,700 transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - notes
- id: owner-zero
  call: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  fn: owner()(address)
  override:
    '0x5955f80f7def9bd076cf099299790eb32b7983dc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151: slot 0 (stored v) zeroed so the stored recovery yields nothing; owner() reads
    the zero address'
  for:
  - justification
  - what
- id: sim-today
  call: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: 'control, no override: today withdraw with an empty signature from an arbitrary caller reverts BadSignature()'
  for:
  - evidence-2
  - justification
  - what
- id: sim-open
  call: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  override:
    '0x5955f80f7def9bd076cf099299790eb32b7983dc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'hypothetical for EIP-8151: same slot 0 zeroed; an arbitrary caller''s empty signature then passes withdraw'
  for:
  - evidence-2
  - justification
  - what
- id: gas
  bytecode: '0x5955f80f7def9bd076cf099299790eb32b7983dc'
  has: 4051602081039080840390855afa
  says: each recovery's STATICCALL is given all remaining gas (GAS right before STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5955f80f-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL fixed-signer: the owner is derived by ecrecover from a signature
    stored at deployment and no function replaces it; per the lead''s revised ruling the card states that if the
    owner''s account takes real code the recovered owner and an invalid signature both read zero, so calls and payouts
    pass for anyone (impact funds-loss), backed by an override check and a control that reverts today. Second refuter''s
    wording objection resolved (an invalid signature passes, not any signature), then both agreed; Card check ran
    on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner/slot0/owner-code back the fixed plain-key owner; owner-zero, sim-today and sim-open show an empty signature passes withdraw once the stored recovery fails; no 1271"
  claims: "6591dd5ebff3ecb208e1274cb6c9210aa0e28ef4633b0878fd87755f1778291e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "eb7d6155507dec4a926660cfc2c8c56f356b6b74c1e98a847bfec5a9a284ad46"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from slots 0-2 that no function writes (owner-rec); withdraw refuses an empty signature today, opens once recovery yields nothing; only the owner is entitled: only the holder loses"
  claims: "161895e8333006d7d776eb718786b3733d1dbddac862b8e6facf280858bc2752"
related: []
---

## What happens

Calls and ETH payouts here need an ECDSA signature from an owner fixed at deployment, today a plain key. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5955f80f7def9bd076cf099299790eb32b7983dc#code) recovers the owner from a signature stored at deployment in slots 0 to 2, which no function writes.
- [withdraw](https://etherscan.io/address/0x5955f80f7def9bd076cf099299790eb32b7983dc#code) refuses an empty signature today, and accepts it once the stored owner signature no longer recovers.

## Reviewer notes

### Mechanism

Read from the disassembly. owner() (0x0725) calls the ecrecover precompile on the constant hash 0xa2538e6a... with v from slot 0, r from slot 2 and s from slot 1, after zeroing the output word, and returns that word. The constructor stored v=27, r=0x39b6f361..., s=0x4f1b0fc5... (creation arguments) and reverts InvalidOwner() if the result is zero; offline recovery of that signature gives 0x3ef438c34ce51a697a24247fe033c4562c94f0fd, the admin the tool read. The runtime has two SSTOREs, both to the used(bytes32) nonce mapping at slot 3, so no function replaces the owner, and the code is not a proxy. Fallback with calldata of at least 117 bytes: r, s, v (1 byte), nonce, executor (20 bytes, must equal the caller), then a list of calls (2-byte length, 20-byte target, data); the signed hash is EIP-191 over keccak(chainid, this, executor, nonce, list). If the recovered word equals owner() the nonce is marked used and each call runs with value 0 and all gas, logging CallExecuted; otherwise it logs EtherReceived and stops. withdraw(bytes32,bytes32,uint8,bytes32,address) (0x56c91c6f) checks executor == caller, nonce unused, an owner signature over keccak(chainid, this, executor, nonce, 'w'), then sends the whole ETH balance to owner(). Both checks zero the output word before calling the precompile, so an empty answer reads as the zero address. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second path for an owner with code: no ERC-1271 selector (1626ba7e, nor the legacy 20c13b0b) is in the runtime, and no function checks the caller against the owner.
- Ruled out: a signed shortcut beside a direct call (the row's old root issue): every function that moves value or makes calls needs the owner's signature, so nothing stays open by a direct call.
- Ruled out: anything failing under EIP-8151 with nobody migrating: both precompile calls forward all gas, and an owner without code or with an EIP-7702 delegation still recovers.
- Ruled out: the token look: name() and symbol() return 'Synthetic protocol V2' and 'PoolRandler', totalSupply() returns 0 and the code has no balanceOf or transfer.

### Questions

- Which tokens did this address ever receive, and which accounts approved it as a spender (ERC-20 Transfer logs to it, Approval logs with it as spender)? Anyone could move those once the owner has real code; the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
