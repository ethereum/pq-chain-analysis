---
id: contract-0b186669-rotate-signer-before-migrating
format: 2
title: Co-signature check refuses its signers once their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code, and the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  label: 'deployed by Bitget Wallet: Deployer 2'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b1866692f2c4770c3fed4376090f4daec90c00e#code
  copies: 2
  family: b7dc5f9b5f9c999bedf3c8447e131d95
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with addSigners and removeSigners before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  has: 60015afa
  says: the code calls the recovery precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: refuse
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  data: '0x0db39b9300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: a valid signature from a key outside the signer set is refused with InvalidSigner()
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  bytecode: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  has: 0b135d3f
  absent: true
  says: no shifted form of the ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: signers
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  data: '0x30f3d236'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000743e2e052600e3d1654ccf62eb0286a3d56d658000000000000000000000000a69e0d9c9d3ea8b5b704493b60975a2a3b6bfee5000000000000000000000000a7f1e9c21bfe9ac7addb2f1a9adba9b67e52ed0b0000000000000000000000006e87b871cad8f6f0eae252f5ea4d0277495b9fe1'
  says: the stored signer set holds four keys
  for:
  - what
- id: plain1
  code: '0x0743e2e052600e3d1654ccf62eb0286a3d56d658'
  is: empty
  says: signer 0x0743e2e052600e3d1654ccf62eb0286a3d56d658 is a plain account with no code
  for:
  - notes
- id: plain2
  code: '0xa69e0d9c9d3ea8b5b704493b60975a2a3b6bfee5'
  is: empty
  says: signer 0xa69e0d9c9d3ea8b5b704493b60975a2a3b6bfee5 is a plain account with no code
  for:
  - notes
- id: plain3
  code: '0xa7f1e9c21bfe9ac7addb2f1a9adba9b67e52ed0b'
  is: empty
  says: signer 0xa7f1e9c21bfe9ac7addb2f1a9adba9b67e52ed0b is a plain account with no code
  for:
  - notes
- id: plain4
  code: '0x6e87b871cad8f6f0eae252f5ea4d0277495b9fe1'
  is: empty
  says: signer 0x6e87b871cad8f6f0eae252f5ea4d0277495b9fe1 is a plain account with no code
  for:
  - notes
- id: isvalid1
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  fn: isValidSigner(address)(bool)
  args:
  - '0x0743e2e052600e3d1654ccf62eb0286a3d56d658'
  is: true
  says: the contract counts this key as a signer
  for:
  - notes
- id: add
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  data: '0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner can add a signer key with addSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  data: '0x8d361e43000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000743e2e052600e3d1654ccf62eb0286a3d56d658'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner can remove a signer key with removeSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  fn: addSigners(address[])
  args:
  - - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: owner
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the owner is this Safe
  for:
  - action
  - evidence-2
  - justification
- id: safever
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - evidence-2
- id: threshold
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getThreshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-2
  - what
- id: safeowners
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getOwners()(address[])
  is:
  - '0xba430e784fe11adbc20fa1a99193eed87acd68c7'
  - '0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2'
  - '0xa52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321'
  - '0xbd5bbf1ef0d6eec9010df20ba0d325df97d5957b'
  - '0x27f05308f4b80242d3dca1d5e9c3ae976098e9c8'
  says: the Safe has five owners
  for:
  - evidence-2
  - what
- id: safenonce
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: nonce()(uint256)
  is: 136
  says: the Safe has executed 136 transactions, so it is in use
  for:
  - notes
- id: paused
  call: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: caller
  bytecode: '0x0b1866692f2c4770c3fed4376090f4daec90c00e'
  has: '33611419'
  says: the second signature is recovered and compared with the caller (CALLER, then the compare routine)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b186669, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified contract approving a signed call batch only when one signature recovers to one of four
    stored signers (and a second to the caller); the owner, a live 3-of-5 Safe, can replace signers with addSigners
    and removeSigners. PQ-17, INFORMATIONAL; a candidate on bytecode evidence with the open question of which accounts
    call it. Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call: a signer outside the stored set reverts InvalidSigner; the owner Safe (3 of 5, nonce 136) can call addSigners/removeSigners; not paused; no ERC-1271"
  claims: "2d72affe90955abdd7ed11ad9a082ff2a3392b57d744b9d90fa5cceec2293dd5"
related: []
---

## What happens

This contract approves a signed batch of calls only if one signature comes from a key in its stored set of four signers; it is not paused. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its owner, a 3-of-5 Safe, can swap keys.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0b1866692f2c4770c3fed4376090f4daec90c00e#code): a signature from a key outside the signer set is refused with InvalidSigner(); there is no ERC-1271 path.
- [Owner](https://etherscan.io/address/0x9287b8e84d972dd02f618bbed45b9a6d7ed16384): a Safe with 5 owners and threshold 3 that can call addSigners and removeSigners.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x0db39b93 takes (calls[], nonce, a word, sigA, sigB): it requires not paused, flips a bit in a nonce bitmap (slot 6, InvalidNonce on reuse), builds an EIP-712 hash over chain id, caller, the two words, this address and the hashed calls, then recovers sigA with OpenZeppelin tryRecover (precompile 1 called with all gas) and requires the recovered address to be in the signer set (mapping slot 5, else InvalidSigner 0x815e1d64), then recovers sigB and requires it to equal msg.sender (else InvalidSignature). It returns true; it executes nothing itself. addSigners/removeSigners are onlyOwner (OwnableUnauthorizedAccount); the owner is a 3-of-5 Safe 1.3.0 with nonce 136. The four signers are plain accounts (no code, nonce 0). A separate operator set (slot 3) only gates rescueETH, which sends the balance to the safe address. Under EIP-8151 a signer whose account takes real code recovers to nothing and fails the set check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor 0b135d3f is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: dormancy: the contract is not paused, and the owner Safe has executed 136 transactions.
- Ruled out: the second signature must recover to the caller itself; an account that calls this with real code (not an EIP-7702 delegation) would also fail, which concerns the calling account's own key rather than the stored signer set and may deserve its own row.
- Ruled out: the other address that runs this code was not examined; its state is its own.

### Questions

- Which accounts or wallet code call this contract (the study counts 33 transactions in 90 days, the dossier none as direct calls), and so who relies on it? This needs traces or logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
