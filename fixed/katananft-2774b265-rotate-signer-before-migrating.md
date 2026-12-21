---
id: katananft-2774b265-rotate-signer-before-migrating
format: 2
title: NFT sale's withdrawals and allowlist mints stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  name: KatanaNFT
  code: verified
  code_url: https://etherscan.io/address/0x2774b26561d893ef1e04fca3efb54de10495244c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c09510c1a09240bc219d435d2d8708a68ebbb4e'
value:
  usd: 63
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: '@grexie/signable/contracts/Signable.sol'
  lines:
  - 33
  - 42
  has: ecrecover(
  says: 'the recovered address must equal the stored signer, else ''Signable: invalid signature'''
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer-read
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: '@grexie/signable/contracts/Signable.sol'
  line: 27
  has: address _signer = this.signer();
  says: the expected signer is read from signer()
  for:
  - evidence-1
- id: signer
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: project:/src/contracts/KatanaNFT.sol
  lines:
  - 84
  - 86
  has: return _signer;
  says: signer() returns the stored _signer
  for:
  - what
- id: setter
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: project:/src/contracts/KatanaNFT.sol
  lines:
  - 88
  - 90
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: project:/src/contracts/KatanaNFT.sol
  lines:
  - 328
  - 336
  has: verifySignature(abi.encode(this.withdraw.selector, to), signature)
  says: withdraw sends the ETH out only after verifySignature
  for:
  - evidence-1
  - what
  - whose
- id: wl
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: project:/src/contracts/KatanaNFT.sol
  lines:
  - 142
  - 145
  has: abi.encode(this.mintWhitelist.selector, amount, reserved, whitelist),
  says: mintWhitelist requires the signer's signature
  for:
  - evidence-1
  - what
- id: mint-pay
  source: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  file: project:/src/contracts/KatanaNFT.sol
  line: 118
  has: 'require(_price * amount == msg.value, ''KatanaNFT: Invalid eth amount'');'
  says: the ETH held comes from buyers paying the mint price to the sale
  for:
  - whose
- id: signer-call
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: signer()(address)
  is: '0xfef7a38186a09aae059ede298e2216d4f3a5ab93'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xfef7a38186a09aae059ede298e2216d4f3a5ab93'
  is: empty
  says: the signer has no code at the block, so its signatures recover today
  for:
  - what
- id: owner
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: owner()(address)
  is: '0x8c09510c1a09240bc219d435d2d8708a68ebbb4e'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8c09510c1a09240bc219d435d2d8708a68ebbb4e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x8c09510c1a09240bc219d435d2d8708a68ebbb4e'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - evidence-2
- id: paused
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: paused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2774b26561d893ef1e04fca3efb54de10495244c'
  is: '35000000000000000'
  says: the contract holds 0.035 ETH
  for:
  - what
- id: supply
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token is minted
  for:
  - notes
- id: max
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: maxSupply()(uint256)
  is: '5555'
  says: the sale caps supply at 5,555 tokens
  for:
  - notes
- id: wl-time
  call: '0x2774b26561d893ef1e04fca3efb54de10495244c'
  fn: whitelistSaleTime()(uint256)
  is: '1683820800'
  says: the allowlist sale opened on 2023-05-11
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2774b265, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KatanaNFT: withdraw and mintWhitelist run only on an ECDSA signature recovered to the stored
    signer, no ERC-1271 and no unsigned ETH exit; the owner (a live account without code) replaces the signer with
    setSigner. Not paused, holds 0.035 ETH, 1 of 5,555 minted. A migration notice: INFORMATIONAL PQ-17 (was LOW),
    impact liveness (a signed withdraw can send the ETH anywhere). No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (Signable.sol:26-45) ecrecovers against stored _signer on withdraw/mintWhitelist; owner EOA can setSigner (KatanaNFT.sol:88); node checks all ok"
  claims: "7675520fec92eafde05bec5f0de6a051f6de55181fc05211cdda1197999d320a"
related: []
---

## What happens

This NFT sale, not paused and holding 0.035 ETH, pays out its ETH only with an ECDSA signature from its stored signer, which also approves allowlist mints. If the signer's account takes real code, both stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw and mintWhitelist](https://etherscan.io/address/0x2774b26561d893ef1e04fca3efb54de10495244c#code) recover the signature with ECDSA and require it to match the stored signer.
- [setSigner](https://etherscan.io/address/0x2774b26561d893ef1e04fca3efb54de10495244c#code) lets the [owner](https://etherscan.io/address/0x8c09510c1a09240bc219d435d2d8708a68ebbb4e), an account without code that has sent 15 transactions, replace the signer.

## Reviewer notes

### Mechanism

The Signable modifier verifySignature reads signer() (the stored _signer), requires it non-zero, rejects a reused signature, and requires ecrecover over keccak256(uniq, nonce, msg.sender, message) to equal the signer (Signable lines 26-45). withdraw, withdrawSender, withdrawToken and withdrawSenderToken (KatanaNFT lines 319-373) carry this modifier and are the only ways ETH or tokens leave; ETH goes out with a 2,300-gas transfer to the address the caller names (line 315). mintWhitelist (lines 133-180) carries it too; the public mint (lines 112-131) needs no signature. setSigner (line 88, onlyOwner) replaces the signer; the owner is an account without code with nonce 15. At the block the signer is 0xfef7...ab93, an account without code; the contract is not paused, holds 0.035 ETH (from mint payments, line 118), has one token minted of 5,555, and the allowlist sale opened on 2023-05-11. The dossier shows no calls in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature compares only the ecrecover result with the stored signer (Signable lines 33-42) and asks no contract.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas; the dossier lists no replays, so nothing is shown to break under the change by itself.
- Ruled out: a direct owner withdrawal: no function moves ETH or tokens without the signer's signature; the owner's way out is setSigner, which uses msg.sender and does not depend on its own signature.
- Ruled out: funds-locked: the ETH transfer goes to any address the caller names in the signed withdraw, so the signer's own account receiving 2,300 gas is not the only exit.
- Ruled out: a dormant or closed path: the contract is not paused, the signer is set, and the allowlist sale time has passed; the owner can change any of these settings.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
