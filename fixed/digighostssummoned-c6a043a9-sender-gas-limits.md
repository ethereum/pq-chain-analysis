---
id: digighostssummoned-c6a043a9-sender-gas-limits
format: 2
title: Mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Minters' wallets leave less spare gas than the dearer recovery needs; a new estimate fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6a043a97986eabc761db0616513546043ee489a'
  name: DigiGhostsSummoned
  code: verified
  code_url: https://etherscan.io/address/0xc6a043a97986eabc761db0616513546043ee489a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafafc4a8ff33a0fef37f261a9a466363cf58aafd'
value:
  usd: 202
  whose: operator
  basis: held
activity:
  txs_90d: 214
impact: liveness
action: Have minters 0xe691, 0x78af, 0xc1bc, 0x9412, 0x17fc, 0x33f2, 0x17c3, 0xd2c0, 0x8845, 0x727a re-estimate
  mint gas under EIP-8151.
evidence_level: executed
checks:
- id: caller
  source: '0xc6a043a97986eabc761db0616513546043ee489a'
  file: contracts/DigiGhostsSummoned.sol
  line: 79
  has: if (msg.sender != s.to) revert NotYourVoucher();
  says: the minter named in the voucher must send the mint itself
  for:
  - action
  - what
- id: recover
  source: '0xc6a043a97986eabc761db0616513546043ee489a'
  file: contracts/DigiGhostsSummoned.sol
  line: 84
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: the voucher signature is recovered and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xc6a043a97986eabc761db0616513546043ee489a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: price
  source: '0xc6a043a97986eabc761db0616513546043ee489a'
  file: contracts/DigiGhostsSummoned.sol
  line: 102
  has: if (msg.value != price) revert WrongPrice();
  says: a paid mint pays the price into this contract
  for:
  - whose
- id: withdraw
  source: '0xc6a043a97986eabc761db0616513546043ee489a'
  file: contracts/DigiGhostsSummoned.sol
  lines:
  - 141
  - 143
  has: 'payable(owner()).call{value: address(this).balance}'
  says: only the owner withdraws the whole balance, to itself
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6a043a97986eabc761db0616513546043ee489a'
  is: '111888000000000000'
  says: the contract holds 0.111888 ETH of mint proceeds
  for:
  - whose
- id: open
  call: '0xc6a043a97986eabc761db0616513546043ee489a'
  fn: mintOpen()(bool)
  args: []
  is: true
  says: minting is open at the block
  for:
  - what
- id: supply
  call: '0xc6a043a97986eabc761db0616513546043ee489a'
  fn: totalSupply()(uint256)
  args: []
  is: 199
  says: 199 ghosts are minted at the block
  for:
  - notes
- id: signer
  call: '0xc6a043a97986eabc761db0616513546043ee489a'
  fn: signer()(address)
  args: []
  is: '0x7a6f8fb5f941e89a16c004c129c0426285998ab8'
  says: the voucher key is 0x7a6f...8ab8
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x7a6f8fb5f941e89a16c004c129c0426285998ab8'
  is: empty
  says: the voucher key has no code, so its recovery still succeeds
  for:
  - what
- id: tx1
  tx: '0x56e915f7392da84a0ce7e176ad0a97cac092c03ef9cc3cd3559c2871e03e5024'
  to: '0xc6a043a97986eabc761db0616513546043ee489a'
  ok: true
  says: a paid mint by 0xe691...cd57, limit 176,023, used 173,479, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x84a15c51bcf7f8ec78323e45c77feb8d3f3b9faa36ed2232c7cfa0256ee3f840'
  to: '0xc6a043a97986eabc761db0616513546043ee489a'
  ok: true
  says: a free mint by 0x33f2...4674, limit 216,779, used 213,914, succeeded
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx3
  tx: '0x1fd5f9d93c7fd33c39dafbf6402a5e98ccacd86235f5c3b3508247250009d4ec'
  to: '0xc6a043a97986eabc761db0616513546043ee489a'
  ok: true
  says: the last tight mint found, 2026-11-14, limit 176,023, used 173,479
  for:
  - what
- id: r-today
  replay: '0x56e915f7392da84a0ce7e176ad0a97cac092c03ef9cc3cd3559c2871e03e5024'
  run: today
  ok: true
  says: replayed today the mint reproduces its receipt, 173,479 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x56e915f7392da84a0ce7e176ad0a97cac092c03ef9cc3cd3559c2871e03e5024'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint runs out of gas at its limit of 176,023
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s1-code
  code: '0xe69171feff9b15daa83c0f41edcfba8994ffcd57'
  is: delegation
  says: minter 0xe691...cd57 is an EIP-7702 account that sends its own mints
  for:
  - action
- id: s2-code
  code: '0x33f254bd28fac720246faee2e91384f8484b4674'
  is: empty
  says: minter 0x33f2...4674 is an account without code that sends its own mints
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c6a043a9, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: DigiGhostsSummoned: mint recovers the server voucher (cold, +3,100) with no fixed gas; 44 of 141
    direct mints had limits 2,544-2,865 above the least that passes (= gas used; three re-bisected by the refuter)
    from 10 senders named in the action; relayed mints not tight. LOW PQ-18, liveness, candidate, whose operator
    (mint proceeds). Refuter agreed. 27 tight DelegationManager redeems belong to its existing card.'
related: []
---

## What happens

DigiGhosts mints to its sender against a voucher the server key signs, recovered by ecrecover with no fixed gas amount; minting is open. 44 of 141 mints sent straight here had limits 2,544 to 2,865 above the least that passes; a recovery costs 3,100 more under EIP-8151, so they fail.

## Evidence

- [mint](https://etherscan.io/address/0xc6a043a97986eabc761db0616513546043ee489a#code) recovers the server's voucher signature with ecrecover and compares it with the stored signer.
- [This mint](https://etherscan.io/tx/0x56e915f7392da84a0ce7e176ad0a97cac092c03ef9cc3cd3559c2871e03e5024) succeeds replayed today and runs out of gas under EIP-8151 at its sender's limit of 176,023.
- [Another minter's](https://etherscan.io/tx/0x84a15c51bcf7f8ec78323e45c77feb8d3f3b9faa36ed2232c7cfa0256ee3f840) free mint had a limit of 216,779, 2,865 above the least that passes.

## Reviewer notes

### Mechanism

mint (DigiGhostsSummoned.sol 77-112) requires mintOpen (78) and msg.sender == the voucher's to (79), hashes the EIP-712 Summon voucher and requires ECDSA.recover of it to equal the stored signer (84), 0x7a6f8fb5f941e89a16c004c129c0426285998ab8 at the block, an account without code. ECDSA.recover is a plain ecrecover (ECDSA.sol 190) given all but 1/64 of the gas, so the code fixes no gas amount. The signer is only compared with a stored value and is neither sender nor target, so the recovered account is cold: 3,100 more gas under EIP-8151, one recovery per mint. Deployed at block 26,281,441 (2026-10-27); 199 Summoned events up to the block (totalSupply 199): 141 transactions sent straight to mint, 29 via DelegationManager 0xdb9b1e94 redeemDelegations, 29 via EntryPoint 0x5ff137d4 handleOps. Margins by eth_call bisect at the block before each mint (same sender, calldata and value): for all 44 direct mints with a limit less than 3,100 above gas used, gasUsed passes and gasUsed - 1 fails, so the least that passes is gasUsed; their limits sit 2,544 (35), 2,573 (2), 2,593 (1), 2,594 (2), 2,709 (2) or 2,865 (2) above it. The other 97 pass by eth_call 3,100 below their limits. First tight 2026-10-30, last 2026-11-14 (block 26,411,653); last mint found 2026-11-14 (block 26,415,687).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: who is tight (tight of direct mints): 0xe69171fe 13/13, 0x78af47e0 9/9, 0xc1bc1b32 7/7, 0x94128139 5/7, 0x17fccee7 4/9, 0x33f254bd 2/2, 0x17c3402f 1/4, 0xd2c0d3c4 1/1, 0x8845bf29 1/7, 0x727a5190 1/4.
- Ruled out: a gas amount fixed in the code: ECDSA.sol 190 is a plain ecrecover; the eip8151 replay ends out of gas at the sender's own limit.
- Ruled out: mints via DelegationManager 0xdb9b1e94: 27 type-2 ones pass by eth_call at their limits and fail 3,100 below; that contract's own row (delegationmanager-db9b1e94-sender-gas-limits) carries them.
- Ruled out: mints via EntryPoint 0x5ff137d4: all 29 handleOps, and each account's mint call at its signed call gas limit, pass by eth_call 3,100 below; not tight.
- Ruled out: the signer's migration notice is not this card; owner 0xafafc4a8 can replace the key with setSigner (127).

### Questions

- No eip8151_more_gas replay exists for 0x56e915f7392da84a0ce7e176ad0a97cac092c03ef9cc3cd3559c2871e03e5024: that more gas fixes it rests on the code fixing no gas amount to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
