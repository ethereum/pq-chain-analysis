---
id: lamportwallet-25b190e7-signed-shortcut-lost
format: 2
title: Wallet's signed messages stop counting if its signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed messages stop if the signer migrates; the wallet still acts on chain on Lamport signatures,
  so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  name: LamportWallet
  code: verified
  code_url: https://etherscan.io/address/0x25b190e7db2f88af7f583872ac6111a5a1f6074e#code
  copies: 13
  family: f0fd9123dfee598ee1903c42e87aa0e1
  upgradeable: 'no'
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve on chain through execute instead of by ERC-1271 signed message before moving the signing account
  to real code.
evidence_level: source
checks:
- id: erc1271
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 399
  has: if (recoverSigner(_hash, _signature) == signer) {
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 457
  has: _signer = ecrecover(
  says: recoverSigner recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: signer-ctor
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 383
  has: signer = _signer;
  says: the signer is stored by the constructor
  for:
  - what
- id: owner-comment
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 391
  has: Verifies that the signer is the owner of the signing contract.
  says: the source describes the signer as the wallet's owner
  for:
  - action
  - whose
- id: signer-at
  call: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  fn: getSigner()(address)
  args: []
  is: '0x80a0b64a36b2811fe0d015724306e20f7b94c103'
  says: the stored signer at the block
  for:
  - evidence-1
- id: signer-eoa
  code: '0x80a0b64a36b2811fe0d015724306e20f7b94c103'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0x80a0b64a36b2811fe0d015724306e20f7b94c103'
  is: 0
  says: the signer account has sent no transaction by the block
  for:
  - notes
- id: lamport
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 2029
  has: keccak256(abi.encodePacked(currentpub)) == pkh
  says: onlyLamportOwner requires the posted Lamport public key to match the stored key hash before verifying the
    Lamport signature
  for:
  - evidence-2
  - justification
  - what
- id: execute-auth
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  line: 2093
  has: onlyLamportOwner(currentpub, sig, nextPKH, cdata)
  says: execute is authorised by a Lamport signature over its call data
  for:
  - evidence-2
  - justification
  - what
- id: execute-call
  source: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  file: LamportWallet.sol
  lines:
  - 2099
  - 2102
  has: caddrs.call{
  says: execute makes an arbitrary call with value and gas from the wallet
  for:
  - action
  - evidence-2
  - what
- id: pkh-set
  call: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  fn: getPKH()(bytes32)
  args: []
  is: '0x7f9f5e204b416f52bcf81c649f9389df844345cab5c526f62ff5b006a6088cd9'
  says: a Lamport key hash is set at the block
  for:
  - evidence-2
- id: initialized
  storage: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  slot: '0x3'
  is: 1
  says: the Lamport initialized flag is set
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  is: 14168214967225251
  says: the wallet holds 0.0142 ETH at the block
  for:
  - whose
- id: gas-all
  bytecode: '0x25b190e7db2f88af7f583872ac6111a5a1f6074e'
  has: 855afa158015
  says: the recovery is a STATICCALL with all remaining gas, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25b190e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LamportWallet: its ERC-1271 check accepts only an ECDSA recovery equal to the signer set by the
    constructor (no setter, no upgrade); execute, gated by a Lamport signature, still makes any call. Re-rated from
    LOW to INFORMATIONAL PQ-19 on the same root issue: if the ECDSA signer''s account takes real code, only messages
    confirmed for other contracts stop; the wallet still acts on chain. Assumes the Lamport key holder and the ECDSA
    signer are the same owner (source comment, line 391). The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (LamportWallet.sol:399) needs ecrecover == a signer set only at :383, a codeless key on the node, while execute (:2085-2106) still makes the same calls on Lamport signatures"
  claims: "69f114ebb186240d71c7d24fca5877e8b84044a99ca0d9ec49ee67cdfa905416"
related: []
---

## What happens

This wallet acts on Lamport signatures and answers ERC-1271 signature checks with an ECDSA key set at creation. Once that key's account takes real code, those checks fail; an EIP-7702 delegation keeps working, and execute still makes the same calls on chain.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x25b190e7db2f88af7f583872ac6111a5a1f6074e#code) accepts a message only when an ECDSA recovery equals the stored signer, an account with no code.
- [execute](https://etherscan.io/address/0x25b190e7db2f88af7f583872ac6111a5a1f6074e#code) makes any call once a Lamport signature matches the stored key hash, which is set at the block.

## Reviewer notes

### Mechanism

isValidSignature (lines 393-404) calls recoverSigner (lines 412-473), which checks the length, s and v, recovers an ECDSA address from the EthSign-prefixed hash with ecrecover (line 457), requires it to be non-zero, and returns 0x1626ba7e only if it equals the stored signer. signer is written in the constructor (line 383) and by no other line of the source; the contract is not upgradeable and has no delegatecall. Under EIP-8151 a signer account with real code recovers nothing, so recoverSigner reverts and every ERC-1271 check for this wallet fails; an EIP-7702 delegation still recovers. The wallet's own actions (execute, sendEther, setTenRecoveryPKHs) go through onlyLamportOwner (lines 2021-2044): the posted public key must hash to the stored pkh and a Lamport signature over the call data and the next key hash must verify; no ECDSA is involved. execute (lines 2085-2106) makes an arbitrary call with value and gas, so whatever a protocol would accept from the wallet by signed message (an approval, an order) the wallet can still do by a direct on-chain call. At the block: signer 0x80a0b64a36b2811fe0d015724306e20f7b94c103 has no code and nonce 0; the wallet is initialized, its pkh is set, its recovery key hashes are all zero, and it holds 0.0142 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile with GAS then STATICCALL (bytes 855afa), forwarding all gas.
- Ruled out: the signer already having code or being unset: getSigner() is an account with empty code and nonce 0 at the block.
- Ruled out: an unused implementation: the wallet is deployed with its own constructor arguments, initialized (slot 3 is 1) and its pkh is set.
- Ruled out: a way to replace the signer: only the constructor writes signer (line 383); the code is not upgradeable, so the action asks the key holder to use execute, not to rotate.
- Ruled out: an exit locked by the change: funds move by execute or sendEther on Lamport signatures, which EIP-8151 does not touch, so the impact is liveness.
- Ruled out: other copies: the dossier counts 13 addresses with this code; this card covers this address only, and the other copies were not opened.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
