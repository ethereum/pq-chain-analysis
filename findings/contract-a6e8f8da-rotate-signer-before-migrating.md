---
id: contract-a6e8f8da-rotate-signer-before-migrating
format: 2
title: NFTXchange token sale purchases fail if the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop when the signing account takes real code; the owner can replace the key, so this is
  a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  code: bytecode
  code_url: https://etherscan.io/address/0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51e46fddf884518d96ebea18023f7b2d0a82582a'
value:
  usd: 93
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignAddress before that key's account takes real code.
evidence_level: executed
checks:
- id: buy-tx
  tx: '0x5d5b345c301fede8284f2a2ab6c20af97f36149d8ff260f5c5e3cc27151ff3e6'
  to: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  ok: true
  says: a real purchase paid ETH to this contract with a code, a message and a 65-byte signature and succeeded
  for:
  - evidence-1
  - what
- id: token-name
  call: '0xd1757e96c82e265818adc35a903692ab700429c6'
  fn: name()(string)
  is: NFTXchange
  says: the token the sale pays out is named NFTXchange
  for:
  - what
- id: buy-badsig
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0x8d3d4eb60000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000648b4557c71087ac3a3934e82d417d06393dd6335670aa65cceb66ae77daf8f2dbd9e42800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000a34453245424535344330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b7fac284d4a0b8db4de89f90b83dbd2afcde6cafc1a398317eed747d656528982f957960d4c1e8eea80e00015080974e23ef38dae66f78299a887f88bfb35c731c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xdbbd4880cc6fb401d67b58c940ec6c680d74e420'
  at: 17486659
  reverts_with: signature errror
  says: 'the same purchase call with one signature byte changed reverts with the signature error: the signature
    must recover the required signer'
  for:
  - evidence-2
  - what
- id: ecdsa-v
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0x8d3d4eb60000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000648b4557c71087ac3a3934e82d417d06393dd6335670aa65cceb66ae77daf8f2dbd9e42800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000a34453245424535344330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b7fac384d4a0b8db4de89f90b83dbd2afcde6cafc1a398317eed747d656528982f957960d4c1e8eea80e00015080974e23ef38dae66f78299a887f88bfb35c731d00000000000000000000000000000000000000000000000000000000000000'
  from: '0xdbbd4880cc6fb401d67b58c940ec6c680d74e420'
  at: 17486659
  reverts_with: invalid signature 'v' value
  says: a malformed signature hits the standard ECDSA library's v-range revert, so the recovery is the ordinary
    ecrecover path
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  slot: 2
  is: '0xc20aeb821b41bace4e77896a21900f3e822ca369'
  says: the contract's signer slot holds 0xc20aeb821b41bace4e77896a21900f3e822ca369, the key that signed the real
    purchase
  for:
  - evidence-2
  - what
- id: eip191
  bytecode: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the code hashes with the \x19Ethereum Signed Message:\n32 prefix before recovering
  for:
  - evidence-2
- id: high-s
  bytecode: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the code carries the standard ECDSA library's high-s guard
  for:
  - evidence-2
- id: erc1271
  selector: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the final ERC-1271 selector is absent from the code: a signer that is a contract is never asked'
  for:
  - evidence-2
  - justification
  - what
- id: erc1271-legacy
  selector: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: 'the legacy isValidSignature selector is absent too: there is no contract-signer path'
  for:
  - justification
  - what
- id: setsign-owner-ok
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0x15137045000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x51e46fddf884518d96ebea18023f7b2d0a82582a'
  says: 'the owner''s address can call setSignAddress: the call succeeds (read-only eth_call)'
  is: 0x
  for:
  - action
  - justification
- id: setsign-stranger
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0x15137045000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x00000000000000000000000000000000000b00b5'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'any other address is refused: setSignAddress is behind the owner check'
  for:
  - action
  - justification
- id: rescue-owner-ok
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0xdf8de3e70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x51e46fddf884518d96ebea18023f7b2d0a82582a'
  says: the owner's address can call the rescue function that sends the balance to the owner (read-only eth_call)
  is: 0x
  for:
  - whose
- id: rescue-stranger
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  data: '0xdf8de3e70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000b00b5'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'any other address is refused: the balance moves only for the owner'
  for:
  - whose
- id: owner-call
  call: '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  fn: owner()(address)
  is: '0x51e46fddf884518d96ebea18023f7b2d0a82582a'
  says: the owner at the block is 0x51e46fddf884518d96ebea18023f7b2d0a82582a
  for:
  - notes
- id: owner-eoa
  code: '0x51e46fddf884518d96ebea18023f7b2d0a82582a'
  is: empty
  says: the owner is an externally owned account, so the key can act
  for:
  - notes
- id: signer-eoa
  code: '0xc20aeb821b41bace4e77896a21900f3e822ca369'
  is: empty
  says: the signing key's account holds no code at the block today
  for:
  - notes
- id: allowance
  call: '0xd1757e96c82e265818adc35a903692ab700429c6'
  fn: allowance(address,address)(uint256)
  args:
  - '0xc3329cff922fdbc6a2c9e29a9ddffddd793b334b'
  - '0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf'
  is: '897000000000000000000'
  says: the treasury's token allowance to the sale still stood at 897 tokens at the block, so the payout side is
    not exhausted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6e8f8da, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An NFTXchange token sale: the buy (selector 0x8d3d4eb6, the only path to its one ECDSA recovery)
    takes a code, a message and a 65-byte signature, requires the message to hash to the purchase ("Hash failed"
    otherwise), and recovers with the standard ECDSA library (high-s guard, v-range revert, full-gas precompile
    call, both ERC-1271 selectors absent) against the one key stored in slot 2, so purchases revert "signature errror"
    if that key''s account takes real code; an EIP-7702 delegation still recovers. At the block the key''s account
    0xc20aeb821b41bace4e77896a21900f3e822ca369 is still a codeless EOA, the treasury''s 897-token payout allowance
    still stands and no call reached the contract in the 90 days to the block, so the signed path is open though
    idle. setSignAddress (owner-only; owner 0x51e46fddf884518d96ebea18023f7b2d0a82582a, a live EOA, nonce 239) is
    the only write to the key slot and rescue sends the balance to the owner, so the owner can rotate before any
    migration and nothing is locked for good: the row''s LOW became INFORMATIONAL under the migration-notice rubric.
    The author re-ran the real 2023 purchase by eth_call at the block (succeeds; one flipped signature byte reverts
    "signature errror"; overriding slot 2 alone in that call makes the unchanged signature revert, which pins the
    compare to the stored slot). The refuter agreed after 17 checks of its own (no unsigned buy, the buy still reaches
    the signature check at the block, owner-only setSign and rescue, signer and owner both codeless EOAs); no correction
    to the row''s data was needed. whose stays empty: the balance''s ownership is not established on chain.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's checks re-ran ok at the block; the stored signer is still a codeless EOA and the payout allowance stands, so the signed buy path is open though idle."
  claims: "da634c404106a729cd41ee35ff0e53fc0c174eb507eb8b77d56a25105a814f9e"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ECDSA.recover to equal the one stored signer (buy-badsig, signer-slot, high-s), setSignAddress is owner-only and replaces it, no ERC-1271 selector in any form is in the code, and the payout allowance and owner account are live at the block."
  claims: "da634c404106a729cd41ee35ff0e53fc0c174eb507eb8b77d56a25105a814f9e"
related: []
---

## What happens

A buyer buys NFTXchange tokens by sending ETH with a code, a message and a signature. The signature must recover the one key the contract stores, or the purchase reverts. If that key's account takes real code, recovery fails and purchases stop; an EIP-7702 delegation keeps working.

## Evidence

- [A 2023 purchase](https://etherscan.io/tx/0x5d5b345c301fede8284f2a2ab6c20af97f36149d8ff260f5c5e3cc27151ff3e6) sent ETH with a code, a message and a 65-byte signature, and the buyer received tokens.
- [The code](https://etherscan.io/address/0xa6e8f8da348f41d061d2a1b20c9cd22850050ccf#code) recovers with the standard ECDSA library, requires the one address it stores, never the signer's contract.

## Reviewer notes

### Mechanism

The buy function (selector 0x8d3d4eb6, the only path to the contract's single ECDSA recovery) requires the 32-byte message the buyer passes to match the purchase ("Hash failed" otherwise), then requires ECDSA.recover(keccak256("\x19Ethereum Signed Message:\n32" ++ message), signature) to return the address in storage slot 2 ("signature errror" otherwise), then checks the sent ETH ("amount error"), a per-code record, and pays tokens from the allowance a treasury (0xc3329cff…) granted the contract. setSignAddress (0x15137045), behind Ownable's owner check (slot 0), is the only write to slot 2; rescue (0xdf8de3e7) sends the ETH balance to the owner. At the block: slot 2 holds 0xc20aeb821b41bace4e77896a21900f3e822ca369, an EOA with no code (the address recovered in all 164 signed calls the study's tables list, last at block 22,161,943; no calls to the contract in the 90 days to the block); the owner is 0x51e46fddf884518d96ebea18023f7b2d0a82582a, an EOA with nonce 239; the treasury's allowance to the contract still stood at 897 tokens. The recovery is the standard ECDSA library (high-s guard, v-range revert, full-gas precompile call), so an account with real code cannot be recovered. Re-running the real purchase by eth_call just before it was mined succeeds; the same call with one signature byte flipped reverts "signature errror"; overriding only slot 2 to another address in that eth_call makes the unchanged signature revert, which pins the comparison to the stored slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (final 0x1626ba7e nor legacy 0x20c13b0b) appears in the runtime code; the signer is only ever recovered.
- Ruled out: No fixed-gas recovery: the precompile call forwards all remaining gas (GAS before STATICCALL), so no purchase fails on a 3,000-gas recovery.
- Ruled out: Only setSignAddress writes the signer slot: the runtime code has no other SSTORE to slot 2.
- Ruled out: Not a proxy and no copies: the scaffold reads no delegation or proxy and the study's tables list this address alone on this code; the contract itself took the real purchases.
- Ruled out: No replay is cited: the dossier lists no fork replays for this family, and re-running the purchase at the pinned block fails on the buyer's ETH balance, not on the contract.
- Ruled out: No project named: the token sold here is named NFTXchange on chain but is not the NFTX protocol's token (0x87d73e916d7057945c9bcd8cdd94e42a6f47f776), and nothing verified or on chain names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
