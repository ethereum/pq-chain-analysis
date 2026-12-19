---
id: contract-6a33c185-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the one stored signer's account takes real code; the owner can install another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  code: bytecode
  code_url: https://etherscan.io/address/0x6a33c185f28a53d9651da5b4908983c4fb406e76#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
value:
  usd: 250
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with addSigner and removeSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 855afa15801561094e573d6000803e3d6000fd5b505060408051601f1901516001600160a01b03811660009081526002602052919091205490925060ff1690506109b9
  says: the claim calls the recovery precompile with all gas, reads the recovered address and requires its flag
    in the signer mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: zero-word
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 6040516000815260200160405260405161092c
  says: the word the recovered address is read from is zeroed before the call, so an empty answer reads as address
    zero
  for:
  - what
- id: zero-not-signer
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0xb91816110000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: address zero is not a signer, so an empty recovery is refused
  for:
  - what
- id: count
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 600154158015906107e5575060015485145b80156107f2575060015483145b80156107ff575060015481145b
  says: the claim needs a non-empty signer set and as many v, r and s values as there are signers
  for:
  - evidence-1
- id: one-signer
  storage: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  slot: 1
  is: 1
  says: the signer array holds one entry
  for:
  - justification
  - what
- id: signer0
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x52101a9e2ef26a824cf12701b2d49fbfec1e8e59'
  says: the one signer
  for:
  - what
- id: signer-eoa
  code: '0x52101a9e2ef26a824cf12701b2d49fbfec1e8e59'
  is: empty
  says: the signer has no code today, so its signatures still recover
  for:
  - notes
- id: signer-flag
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0xb918161100000000000000000000000052101a9e2ef26a824cf12701b2d49fbfec1e8e59'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer's flag is set
  for:
  - notes
- id: no-1271
  selector: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer with code through ERC-1271
  for:
  - what
- id: pays
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 610aa160208901896111f6565b6001600160a01b031663a9059cbb
  says: after the signatures, the claim calls the token's transfer (the other branch sends ETH)
  for:
  - what
- id: pays-eth
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 6001600160a01b0316896040013560405160006040518083038185875af1
  says: when the token is address zero, the claim sends the amount in ETH to the recipient
  for:
  - what
- id: claim-open
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0x279ecd42000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000012222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: not autho signer
  says: 'a claim with a bogus signature passes the start, time, count and deadline checks and is refused at the
    signer check: the path is open'
  for:
  - evidence-1
  - what
- id: started
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  fn: claimStart()(bool)
  is: true
  says: claims are switched on
  for:
  - notes
- id: add
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 600180546001600160a01b03831660008181526003602090815260408083209490945560029052828120805460ff191685179055835480850185559381527fb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6
  says: addSigner records the index, sets the signer flag and appends the address to the signer array
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 6001600160a01b0383166000908152600260209081526040808320805460ff1916905560039091528120556001805480
  says: removeSigner clears the signer flag and index and shortens the signer array
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-sel
  selector: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  fn: addSigner(address)
  says: addSigner is in the dispatcher
  for:
  - notes
- id: owner-can
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  is: 0x
  says: the owner can call addSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-remove
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0x0e316ab700000000000000000000000052101a9e2ef26a824cf12701b2d49fbfec1e8e59'
  from: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  is: 0x
  says: the owner can call removeSigner on the current signer at the block
  for:
  - action
  - justification
  - what
- id: not-owner
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0x0e316ab700000000000000000000000052101a9e2ef26a824cf12701b2d49fbfec1e8e59'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-2
- id: owner-slot
  storage: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  slot: 0
  is: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  says: the owner
  for:
  - evidence-2
- id: owner-eoa
  code: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: owner-live
  nonce: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  min: 21
  says: the owner has sent transactions; its key is live
  for:
  - action
  - evidence-2
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  is: 250000000
  says: the contract holds 250 USDT
  for:
  - evidence-3
- id: usdt-noreturn
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  is: 0x
  says: USDT's transfer returns no data
  for:
  - evidence-3
- id: withdraw-usdt
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0xbd1f4b52000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa1ba5436ed00e4d1fa6d8aa9623ac33dcd8508bc'
  reverts: true
  says: the owner's withdrawErc20 of USDT reverts at the block
  for:
  - evidence-3
- id: claim-decode
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 5af1158015610b0e573d6000803e3d6000fd5b505050506040513d601f19601f82011682018060405250810190610b329190611405
  says: after the claim's token transfer, the return data is decoded as a bool by the routine at 0x1405
  for:
  - evidence-3
  - what
- id: bool-decode
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: 5b60006020828403121561141757600080fd5b8151
  says: the routine at 0x1405 reverts when fewer than 32 bytes are returned
  for:
  - evidence-3
  - what
- id: withdraw-recipient
  bytecode: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  has: e01b81526001600160a01b037f0000000000000000000000003174aec206b9b690a222a1b4c5dc617879c520878116600483
  says: withdrawErc20 transfers to the immutable address 0x3174…2087, not to the caller
  for:
  - evidence-3
- id: withdraw-to
  call: '0x6a33c185f28a53d9651da5b4908983c4fb406e76'
  data: '0xe82bef29'
  is: '0x0000000000000000000000003174aec206b9b690a222a1b4c5dc617879c52087'
  says: the fixed withdrawal recipient
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a33c185, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: withdrawErc20 pays a fixed contract (0x3174aec2…2087), not the owner, and the claim''s
    transfer decodes the same bool, so the 250 USDT cannot leave by any path today; say so instead of an owner-only
    limit; what-1: the held USDT is not paid by signed claims (they revert on USDT''s missing return value); the
    card should say the notice concerns ETH and tokens that return a bool, not the funds it holds (the card was
    edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A claim contract (unverified): a claim pays out only with an ECDSA signature from its one stored
    signer 0x52101a9e…; the owner, a live account without code, can swap the key with addSigner/removeSigner. Re-rated
    from LOW to INFORMATIONAL PQ-17 on the same root issue. Reader corrections on the refuter''s two objections:
    the notice covers ETH and tokens that return a bool, since the claim decodes a bool after transfer; and the
    250 USDT it holds cannot leave by any path today (USDT returns nothing, which both the claim and withdrawErc20
    reject), withdrawErc20 sending to the fixed address 0x3174…2087, not the owner. That stuck balance is a bug,
    not usable by anyone.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim accepts only ECDSA recoveries flagged in the one-entry signer set (ecdsa, zero-not-signer, one-signer, no-1271, claim-open); the live EOA owner can call addSigner/removeSigner"
  claims: "5dad399688b0ba9333816eb1f8931e0a25c10616cc7fa7e2079c89be7c300e5b"
related: []
---

## What happens

It pays out ETH or a token that returns a bool when its one stored signer signs the claim with ECDSA; the owner can add and remove signers. If that signer's account takes real code, claims fail until the owner installs another key; an EIP-7702 delegation keeps working.

## Evidence

- [The claim function](https://etherscan.io/address/0x6a33c185f28a53d9651da5b4908983c4fb406e76#code) recovers each signature with ECDSA and refuses any address not in the stored signer set.
- [addSigner and removeSigner](https://etherscan.io/address/0x6a33c185f28a53d9651da5b4908983c4fb406e76#code) change the signer set; the owner, an account without code, can call them.
- [Its 250 USDT](https://etherscan.io/address/0x6a33c185f28a53d9651da5b4908983c4fb406e76#code) cannot leave by any path: USDT's transfer returns nothing, which both the claim and withdrawErc20 (to a fixed address) reject.

## Reviewer notes

### Mechanism

Unverified bytecode. claim((token,to,amount,x,deadline,id),uint8[],bytes32[],bytes32[]) (0x279ecd42) requires claimStart on (slot 8), block.timestamp >= startTimestamp (slot 9, 0), to != 0, id unused (slot 6), and as many v, r, s as there are signers (array at slot 1, length 1), and deadline not past. It hashes an EIP-712 message (domain separator in slot 7, per-recipient nonce in slot 4), then for each index below the signer count calls the ecrecover precompile with all gas, reverts if the call fails, reads the result from a word it zeroed first, and requires isSigner (slot 2 mapping, selector 0xb9181611) to be true; isSigner(0) is false. It then pays ETH (token 0) or calls the token's transfer and decodes a bool. Signatures need not be distinct, so with one signer one signature suffices. Under EIP-8151 a signer with real code recovers nothing, the zero word stays, and the claim reverts. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) are behind the Ownable check; they set or clear the slot 2 flag and the array entry. The owner is an EOA with nonce 21; simulated calls from it to both succeed at the block. withdrawErc20 and withdrawEth send only to the immutable fundAddress 0x3174aec206b9b690a222a1b4c5dc617879c52087, not to a claimant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another path for a signer with code: isValidSignature(bytes32,bytes) is absent and the only static call in the claim is to the precompile.
- Ruled out: A dead key: the signer 0x52101a9e2ef26a824cf12701b2d49fbfec1e8e59 is set, has no code and nonce 0 (presumed live); the owner has no code and nonce 21.
- Ruled out: A closed path: claimStart is on, startTimestamp is 0, and a claim with a bogus signature reaches the signer check and reverts 'not autho signer'.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas (GAS opcode), not a fixed amount.
- Ruled out: A direct path for the same act: the owner's withdrawals pay only the fixed fundAddress, never a claimant.
- Ruled out: A signature checked later that another party relied on: the claim is checked in the call that pays it, carries a deadline, and the owner can void pending claims by removing the signer without migrating.
- Ruled out: The 250 USDT: the owner's withdrawErc20 of USDT reverts at the block because USDT's transfer returns no data and the code decodes a bool; a USDT claim uses the same decoding. This is a fault of today, unrelated to EIP-8151, and no one can take the tokens through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
