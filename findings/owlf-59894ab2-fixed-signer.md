---
id: owlf-59894ab2-fixed-signer
format: 2
title: Under The Sign Of The Owl free mint stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  name: OWLF
  code: verified
  code_url: https://etherscan.io/address/0x59894ab2fad941f86b59b94a68a9de5028a4c559#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb2db0483d9dd4256a81572be9db562d01b14710'
value:
  usd: 397
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Keep the AUTH_ADDRESS account free of real code (an EIP-7702 delegation still works); after that, give free
  mints with the owner's mintTo.
evidence_level: source
checks:
- id: free-src
  source: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  file: OWLF.sol
  lines:
  - 1802
  - 1811
  has: require(who == AUTH_ADDRESS, "Wrong Auth");
  says: freemintTo accepts only a signature recovering AUTH_ADDRESS
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  file: OWLF.sol
  line: 1768
  has: address private constant AUTH_ADDRESS = 0x0D654EDb68684e7F66093d6366c309315aAC882F;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-code
  code: '0x0d654edb68684e7f66093d6366c309315aac882f'
  is: empty
  says: the signer has no code today
  for:
  - action
  - what
- id: supply
  call: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  fn: totalSupply()(uint256)
  is: 551
  says: 551 minted
  for:
  - what
- id: max
  call: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  fn: getClaimMax()(uint256)
  is: 600
  says: the claim cap is 600, so minting is open
  for:
  - what
- id: owner
  call: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  fn: owner()(address)
  is: '0xeb2db0483d9dd4256a81572be9db562d01b14710'
  says: the owner, a plain account
  for:
  - action
- id: mintto-src
  source: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  file: OWLF.sol
  lines:
  - 1797
  - 1800
  has: function mintTo(address _to, uint _quantity) public onlyOwner {
  says: the owner mints directly without a signature
  for:
  - action
  - justification
- id: withdraw-src
  source: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  file: OWLF.sol
  lines:
  - 1818
  - 1820
  has: _to.transfer(address(this).balance);
  says: the owner sends the balance to any address
  for:
  - evidence-2
  - justification
  - whose
- id: withdraw-works
  call: '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  fn: withdrawAll(address)()
  args:
  - '0xeb2db0483d9dd4256a81572be9db562d01b14710'
  from: '0xeb2db0483d9dd4256a81572be9db562d01b14710'
  is: ''
  says: a simulated withdrawAll from the owner succeeds
  for:
  - evidence-2
  - justification
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59894ab2fad941f86b59b94a68a9de5028a4c559'
  is: 220000000000000000
  says: the contract holds 0.22 ETH
  for:
  - whose
- id: "who-sends"
  source: "0x59894ab2fad941f86b59b94a68a9de5028a4c559"
  file: "OWLF.sol"
  line: 1802
  has: "function freemintTo(address _to, uint _quantity, bytes memory approvalData) public {"
  says: "freemintTo doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-59894ab2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OWLF: the free mint (551 of 600) needs a signer fixed in code; the owner mints directly with
    mintTo and withdraws with withdrawAll (simulated); withdraw pays an address the owner names: liveness. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The free mint is a refused act; paid claims and owner mints need no signature, and withdrawAll needs none; the signer is a constant; all 11 checks pass."
  claims: "b31bc902d0b1763cce094a52054a1073769e906a2f42c835066534f8f476a744"
related: []
---

## What happens

The Owl NFT's freemintTo mints free tokens only with an ECDSA signature of AUTH_ADDRESS, a constant in the code. Free mints are open (551 of 600 claimable minted). If that account moves to real code, the signed free mint stops. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [freemintTo](https://etherscan.io/address/0x59894ab2fad941f86b59b94a68a9de5028a4c559#code) requires the recovered address to equal the constant AUTH_ADDRESS.
- [withdrawAll](https://etherscan.io/address/0x59894ab2fad941f86b59b94a68a9de5028a4c559#code) lets the owner send the whole balance to any address.

## Reviewer notes

### Mechanism

freemintTo (lines 1802-1811) recovers keccak("Under The Sign Of The Owl Free Mint", _to) with an inline ECDSA library (ecrecover, line 1731) and requires it to equal AUTH_ADDRESS, a constant (line 1768). It is open while totalSupply < _maxClaim (551 < 600) and the owner can raise _maxClaim with setClaim. Paid claim needs no signature; the owner mints with mintTo and withdraws with withdraw/withdrawAll to any address. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signer with code: freemintTo recovers with ecrecover only.
- Ruled out: funds locked: a simulated withdrawAll from the owner to the owner succeeds; the payout goes to an address the owner names, not to the signer.
- Ruled out: the 2,300-gas transfer in withdraw: it pays an address the owner chooses, not the key holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
