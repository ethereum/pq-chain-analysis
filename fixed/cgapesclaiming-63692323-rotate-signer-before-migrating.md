---
id: cgapesclaiming-63692323-rotate-signer-before-migrating
format: 2
title: Ape reward claims stop if the backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  name: CGapesClaiming
  code: verified
  code_url: https://etherscan.io/address/0x6369232305e3f95b1d15c39aa495165280e7e22e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20f7d71b52b3756f3e8919155ee2586421be9a74'
value:
  usd: 615
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with changeSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  file: CGapesClaiming.sol
  line: 453
  has: toEthSignedMessageHash().recover(signature) == _signer
  says: the signed months and amount are recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  file: CGapesClaiming.sol
  line: 453
  has: Verify the backend signature
  says: the source calls the signer the backend
  for:
  - what
- id: claim
  source: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  file: CGapesClaiming.sol
  lines:
  - 460
  - 461
  has: payable(msg.sender).transfer(amount);
  says: claim pays the signed amount of ETH to the caller
  for:
  - evidence-1
  - what
  - whose
- id: rotate
  source: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  file: CGapesClaiming.sol
  lines:
  - 471
  - 473
  has: function changeSigner(address signer_) external onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  file: CGapesClaiming.sol
  lines:
  - 475
  - 476
  has: function withdraw(uint amount) external onlyOwner
  says: the owner can take any amount of the ETH held
  for:
  - whose
- id: owner
  call: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  fn: owner()(address)
  is: '0x20f7d71b52b3756f3e8919155ee2586421be9a74'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x20f7d71b52b3756f3e8919155ee2586421be9a74'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - justification
- id: signer
  storage: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  slot: '0x1'
  is: '0x00000000000000000000000029f5387b7c6019ae879b46f6b0d6fe347d43be30'
  says: the stored signer is the address recovered in past claims
  for:
  - what
- id: signercode
  code: '0x29f5387b7c6019ae879b46f6b0d6fe347d43be30'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: open
  call: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  data: '0xc7f086490000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0408CFcde646bbADa944BF4312e6a2EF61ce8e7b'
  reverts_with: 'ECDSA: invalid signature length'
  says: a claim passes the lock and fails only on its empty signature, so claims are open
  for:
  - what
- id: lastclaim
  tx: '0x68158fb83555df3fa947d34879a52f17c07f491d87cafdab2cfe4e2174c9edc0'
  to: '0x6369232305e3f95b1d15c39aa495165280e7e22e'
  ok: true
  says: a claim that succeeded at block 15,515,587, on 2022-09-11
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63692323, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CGapesClaiming (verified): claims pay ETH only on a signature recovering the stored backend key
    0x29f5 (the signer of all 56 claims; no ERC-1271 path), and the owner, an account with no code, can replace
    it with changeSigner. A key that takes real code stops claims until then: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL, impact liveness. Dormant: claims are open but none since September 2022 (block
    15,515,587; the balance of 0.3408 ETH is unchanged since). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the stored _signer's ECDSA signature (CGapesClaiming.sol:453), owner's changeSigner (471-473) rotates it; the 2022 claim recovers to slot 1's signer 0x29f5\u2026"
  claims: "22f39d07e1ae29d827a19de89c2cf7793e46f1d8e1f5c4a6e4e3f5c1cf516687"
related: []
---

## What happens

This contract pays ETH to holders who claim with a signature from a backend key that the owner can replace. If that key's account takes real code, claims stop; an EIP-7702 delegation keeps working. Claims are open, but none was made since September 2022.

## Evidence

- [claim](https://etherscan.io/address/0x6369232305e3f95b1d15c39aa495165280e7e22e#code) pays a holder when the stored signer key signed its months and amount.
- [changeSigner](https://etherscan.io/address/0x6369232305e3f95b1d15c39aa495165280e7e22e#code) lets the owner, an account with no code at the block, replace the key.
- [The latest claim](https://etherscan.io/tx/0x68158fb83555df3fa947d34879a52f17c07f491d87cafdab2cfe4e2174c9edc0) was made in September 2022.

## Reviewer notes

### Mechanism

claim (lines 460-462) runs verifyInputData (lines 445-456): the months must rise and exceed the caller's last claimed month, then keccak256(abi.encode(to, months, amount)) as an eth_sign hash is recovered with OpenZeppelin ECDSA (ecrecover, line 345) and must equal _signer (line 453); claim then sends amount to the caller with transfer. _signer is set in the constructor and replaced by changeSigner (lines 471-473, onlyOwner). The owner at the block is 0x20f7d71b52b3756f3e8919155ee2586421be9a74, an account with no code. Storage slot 1 holds 0x29f5387b7c6019ae879b46f6b0d6fe347d43be30, the address recovered in the contract's past claims, an account with no code and nonce 0. A call to claim at the block passes the lock check and reverts only on the signature, so claims are open. The contract holds 0.3408 ETH; the owner can withdraw any amount (lines 475-477).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the check compares the recovered address with _signer only (line 453).
- Ruled out: a direct path that does the same act: a holder's payout needs the signature; only the owner's withdraw moves ETH without one, to the owner.
- Ruled out: a fixed gas amount: ECDSA calls ecrecover as a Solidity builtin, which forwards all gas (line 345).
- Ruled out: the signer gating any other act: _signer is read only in verifyInputData; changeSigner, withdraw and flipLock are gated by the owner (and flipLock also by two fixed addresses).
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
