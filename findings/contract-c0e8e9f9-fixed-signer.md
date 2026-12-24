---
id: contract-c0e8e9f9-fixed-signer
format: 2
title: Holopopik NFT mint stops if its fixed signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0e8e9f926b441df1307f9738778c138ac099408#code
  copies: 7
  family: e41f788c69d26ef04d7053b04a3f9d6b
  upgradeable: 'no'
  admin: '0x9a80db74b857b327f2e249eb8c8dfd7594ed413e'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint-signing key a plain account or an EIP-7702 delegation; a new key needs a new collection contract.
evidence_level: bytecode
checks:
- id: key-compare
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 6001600160a01b038116734aea7b69abb482e34bdd1d8c7a6b8dca44f657751461070057
  says: the recovered address must equal the constant key 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 for the mint
    to go on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-authorized
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 60169082015275139bdd08185d5d1a1bdc9a5e9959081d1bc81b5a5b9d
  says: the revert reason of a mismatch is "Not authorized to mint" (22 bytes)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 5b600060018787878760405160008152602001604052
  says: the signature is recovered with the ecrecover precompile (address 1)
  for:
  - evidence-1
  - justification
  - what
- id: price
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 66753d533d968000
  says: the mint price constant is 33,000,000,000,000,000 wei (0.033 ETH) per token
  for:
  - what
- id: name
  call: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  fn: name()(string)
  is: Holopopik
  says: the collection is named Holopopik
  for:
  - what
- id: key-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: no-proxy
  storage: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: not-paused
  storage: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  slot: '0xc'
  is: 0
  says: the pause flag in slot 12 is off at the block
  for:
  - what
- id: pause-read
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 5b600c5460ff161561062657
  says: the mint reverts when the flag in slot 12 is set
  for:
  - what
- id: counter
  storage: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  slot: '0x7'
  is: 0
  says: the mint counter in slot 7 is zero at the block
  for:
  - what
- id: counter-read
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 5b6000610ef66007610ee6565b9050610f02600761130656
  says: the internal mint reads the counter in slot 7 and increments it for each token
  for:
  - what
- id: payout-fee
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 61083473d17237307b93b104c50d6f83cf1e2db99f7a348a82610fc7565b61085b
  says: a share of each payment is sent to the fixed address 0xd17237307b93b104c50d6f83cf1e2db99f7a348a
  for:
  - whose
- id: payout-owner
  bytecode: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  has: 739a80db74b857b327f2e249eb8c8dfd7594ed413e610856
  says: the rest of each payment is sent to the fixed address 0x9a80db74b857b327f2e249eb8c8dfd7594ed413e
  for:
  - whose
- id: owner
  call: '0xc0e8e9f926b441df1307f9738778c138ac099408'
  fn: owner()(address)
  is: '0x9a80db74b857b327f2e249eb8c8dfd7594ed413e'
  says: the owner is the address that receives the sale proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0e8e9f926b441df1307f9738778c138ac099408'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: "who-sends"
  call: "0xc0e8e9f926b441df1307f9738778c138ac099408"
  data: "0x3f288cb800000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Value below price"
  says: "any account can send mint: a plain one is stopped by a check on its input, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c0e8e9f9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Holopopik NFT: the only mint path needs a fresh signature from the constant key 0x4aea..5775
    (the same launchpad key as Grumpy Robots), with no setter, upgrade or ERC-1271. PQ-17 notice, INFORMATIONAL
    from MEDIUM: breaks only if that key moves to real code; open, nothing minted, holds nothing. Refuter agrees.
    Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the only mint compares with constant 0x4aea..5775; no setter, upgrade or ERC-1271; nothing minted"
  claims: "a576f8d883f6d18de525fdf11d281a74d650bf1f991da530c120838bf0d96784"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "bcb8fe7d9c0e2db42bd7bdab9987c30d46e8f98a2b7e66cad07a28bd8583293a"
related: []
---

## What happens

Holopopik sells NFTs for 0.033 ETH each, but only with a signature from one key written into its code. If that key's account takes real code, every mint is refused and nothing can change the key. Minters cannot make it vouch. Sales are open, but no token has been minted yet.

## Evidence

- The [contract code](https://etherscan.io/address/0xc0e8e9f926b441df1307f9738778c138ac099408#code) compares the recovered signer with the constant 0x4aea…5775 and reverts "Not authorized to mint".

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. The payable mint (selector 0x3f288cb8) checks the pause flag in slot 12, the price of 0.033 ETH per token, the supply cap in slot 11, then hashes its arguments with msg.value and recovers the signer with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas, at 0x15e7). At 0x06c5 the result is compared with the PUSH20 constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775; a mismatch reverts "Not authorized to mint". It then checks a deadline (at most 300 s old), mints one token per URI through the internal routine at 0x0eea (which reads and increments the counter in slot 7), and forwards 5% of msg.value to 0xd172…348a and the rest to 0x9a80…413e (the owner) with calls that forward all gas. The key is a constant: no storage slot holds it, and the code has no proxy slot or upgrade function, so only a new deployment changes it. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a direct mint path: the internal mint routine (0x0eea) is jumped to from one place only, inside the signed mint; the owner functions (burn, setMaxSupply, pause, reveal, transferOwnership, renounceOwnership) do not mint.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all gas (GAS STATICCALL at 0x15e7), so EIP-8151's price change breaks nothing by itself.
- Ruled out: a 2,300-gas payout: both proceeds transfers are calls with all gas (0x0fe9), not transfer or send.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the code; it only compares the recovered address.
- Ruled out: the key at the block is an account with no code and nonce 0 (it signs off chain); it is not already a contract.
- Ruled out: the view function 0xf5a7d029 recovers the same signature but changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
