---
id: contract-c0244d0c-rotate-signer-before-migrating
format: 2
title: Claim contract stops paying out if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims break only if the signer's account takes real code; the owner can name a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0244d0c80d883fc4ef4ee896720ae2642fa011a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab8cff4d72bbf61d9af41a10db355ea4a4ec6b9e'
value:
  usd: 78
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new claim signer with setAuthorizedSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-hash
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 6040516bffffffffffffffffffffffff193360601b166020820152603481018490526054810183905260009061045d90607401604051602081830303815290604052805190602001206106e5
  says: the claim hashes the caller with the nonce and the amount
  for:
  - what
- id: prefix
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the hash is wrapped in the eth_sign message prefix before recovery
  for:
  - what
- id: recover
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 6001600160a01b03811660009081526004602052604090205490915060ff166104cd57
  says: the recovered address must be flagged in the signer mapping at slot 4, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: payout
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 339085156108fc029086906000818181858888f1
  says: the claimed amount is sent in ETH to the caller
  for:
  - what
- id: no-1271
  selector: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 6000546001600160a01b031633146103e45760405162461bcd60e51b81526004016102aa90610a07565b6001600160a01b03919091166000908152600460205260409020805460ff1916911515919091179055
  says: setAuthorizedSigner requires the caller to be the owner and writes the signer flag at slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-eth
  bytecode: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  has: 6000546001600160a01b0316331461034e5760405162461bcd60e51b81526004016102aa90610a07565b6000805460405147926001600160a01b039092169183156108fc02918491818181858888f1
  says: removeEth lets the owner send the whole ETH balance to the owner
  for:
  - evidence-2
  - whose
- id: signer-set
  storage: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  slot: '0x6163e59ca0b6e63e404ccb392aee88090ddd05ca8e561959759b43aeca2a7f50'
  is: 1
  says: signer 0xde0e009517f899d661f5d1e448862780f3620607 is authorized at the block
  for:
  - what
- id: signer-code
  code: '0xde0e009517f899d661f5d1e448862780f3620607'
  is: empty
  says: the authorized signer's account has no code yet
  for:
  - what
- id: owner
  storage: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  slot: '0x0'
  is: '0x000000000000000000000000ab8cff4d72bbf61d9af41a10db355ea4a4ec6b9e'
  says: the owner is 0xab8c...6b9e
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xab8cff4d72bbf61d9af41a10db355ea4a4ec6b9e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xab8cff4d72bbf61d9af41a10db355ea4a4ec6b9e'
  min: 64
  says: the owner has sent transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  is: '43204269074153687'
  says: the contract holds 0.0432 ETH to pay claims
  for:
  - what
- id: claim-tx
  tx: '0xb21a72bd90f0e400e3bd7c3fb119a40820ebf1c63a6678f41bfa53ba97867517'
  to: '0xc0244d0c80d883fc4ef4ee896720ae2642fa011a'
  ok: true
  says: a claim to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0244d0c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; claim path live, the owner can replace
    the signer or withdraw.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ecrecover, requires slot-4 signer flag (0x46c), no 1271; signer flagged, codeless; owner EOA can setAuthorizedSigner; live path stated"
  claims: "ef014477f16705243164199c3a200696d9b818779485232c75060e96613323e3"
related: []
---

## What happens

It pays ETH to a caller only with an ECDSA signature from a signer the owner authorized. A signer is authorized at the block and 0.043 ETH is left, so claims are live. If the signer's account takes real code, claims fail until the owner authorizes a new one; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xc0244d0c80d883fc4ef4ee896720ae2642fa011a#code) recovers the signer with ecrecover, requires it in the owner's signer list and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xab8cff4d72bbf61d9af41a10db355ea4a4ec6b9e), an account without code, can set signers with setAuthorizedSigner and withdraw the ETH with removeEth.
- [A claim](https://etherscan.io/tx/0xb21a72bd90f0e400e3bd7c3fb119a40820ebf1c63a6678f41bfa53ba97867517) passed the signature check.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly (a decompiler's output was a lead). claim(uint256,uint256,bytes) (0x5eddd157) hashes caller, nonce and amount (0x40f), adds the eth_sign prefix (0x6e5), and recovers with a STATICCALL to 0x01 that forwards all gas (0x794-0x7aa). The recovered address must be true in the mapping at slot 4, else it reverts 'Not correctly signed' (0x46c-0x48e). The nonce must exceed the caller's last one (slot 2), then userClaimed (slot 3) and totalClaimed (slot 1) grow and the amount goes to the caller with a 2,300-gas transfer (0x56b). setAuthorizedSigner(address,bool) (0x3ae718f0, 0x3ba) is owner-only and writes slot 4. The owner (slot 0) can also change itself with setOwner, withdraw all ETH with removeEth (0x324, 2,300-gas transfer to the owner) and any ERC-20 with removeTokens. Guards at the block: signer 0xde0e...0607 is true in slot 4 (the only address recovered in 2,208 past claims per the study's table, a lead), the balance is 0.0432 ETH, and the owner is an EOA with 64 transactions, so the path is live and the setter is reachable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a proxy or upgrade: no DELEGATECALL in the code; the tool reads it as not upgradeable.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so the higher price breaks nothing by itself.
- Ruled out: the signer already has code: its account is empty and has sent no transaction at the block.
- Ruled out: holdings: Etherscan lists only spam ERC-20 and ERC-1155 transfers in; the card claims neither that it holds nothing nor that claims are the only exit (the owner has removeEth and removeTokens).
- Ruled out: a separate issue not filed here: the claim payout and removeEth use 2,300-gas transfers, which a recipient account with real code may refuse; this is not an EIP-8151 effect on the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
