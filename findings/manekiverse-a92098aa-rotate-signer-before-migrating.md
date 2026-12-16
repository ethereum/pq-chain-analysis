---
id: manekiverse-a92098aa-rotate-signer-before-migrating
format: 2
title: ManekiVerse presale mint fails if its whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  name: ManekiVerse
  code: verified
  code_url: https://etherscan.io/address/0xa92098aa03bcdb09c868960dbc165aa4f2586cd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signing address with setWhiteListSigningAddress before the signer's account takes
  real code.
evidence_level: source
checks:
- id: presale
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: contracts/Maneki.sol
  line: 91
  has: if(state == Status.PRESALE){
  says: the signature check runs in the presale state
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: contracts/Maneki.sol
  line: 100
  has: recover(_signature)
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: contracts/Maneki.sol
  lines:
  - 93
  - 102
  has: whiteListSigningAddress ==
  says: the recovered address must equal the stored whitelist signing address or mint reverts
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: contracts/Maneki.sol
  lines:
  - 129
  - 131
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner
  says: the owner can replace the whitelist signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstate
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: contracts/Maneki.sol
  lines:
  - 134
  - 136
  has: function setSaleState(uint newState) external onlyOwner
  says: the owner can change the sale state
  for:
  - evidence-2
  - what
- id: ozrevert
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0))
  says: an ecrecover that returns address zero is treated as an invalid signature
  for:
  - what
- id: ozthrow
  source: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes recover revert
  for:
  - what
- id: owner
  call: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  fn: owner()(address)
  is: '0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2'
  says: the owner that can set the signing address and sale state
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2'
  is: 41
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  fn: whiteListSigningAddress()(address)
  is: '0xb5ad7f03eb479240157a362eca3213da59407776'
  says: the stored whitelist signing address at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: signercode
  code: '0xb5ad7f03eb479240157a362eca3213da59407776'
  is: empty
  says: the whitelist signer account holds no code at the block
  for:
  - evidence-3
  - justification
- id: signernonce
  nonce: '0xb5ad7f03eb479240157a362eca3213da59407776'
  is: 5
  says: the whitelist signer account has sent transactions, so it is a live key
  for:
  - evidence-3
- id: state
  call: '0xa92098aa03bcdb09c868960dbc165aa4f2586cd0'
  fn: state()(uint8)
  is: 2
  says: the sale is in public sale at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a92098aa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): ManekiVerse presale mint compares an ECDSA
    recovery with the stored whiteListSigningAddress, which the live owner replaces with setWhiteListSigningAddress.
    At block 26,438,999 the sale state is 2 (public sale), so the presale signature path is dormant, not closed:
    the owner (nonce 41) can setSaleState(1) to reopen it; the signer has no code (nonce 5), no ERC-1271 path. A
    signer account taking real code stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed;
    no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: presale mint recovers ECDSA against stored whiteListSigningAddress replaceable by onlyOwner; sale state 2 skips check so dormant but owner can setSaleState(1); signer code-less; no ERC-1271."
  claims: "f8edf4a70ebc8afaffe726c9d79f40e456ff45a6980e713fdd19aa2cc86cafd8"
related: []
---

## What happens

Presale mints need a signature recovering to the stored whitelist address. If the signer's account takes real code, recovery fails and presale mint fails until the owner replaces the key; an EIP-7702 delegation works. The sale is public at the block and skips the check; the owner can reopen presale.

## Evidence

- [Verified source](https://etherscan.io/address/0xa92098aa03bcdb09c868960dbc165aa4f2586cd0#code) requires a presale mint signature that recovers to the stored whitelist signing address.
- The [owner](https://etherscan.io/address/0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2) can replace the signing address with setWhiteListSigningAddress or change the sale state.
- At the block the sale is public (state 2) and the [signing account](https://etherscan.io/address/0xb5ad7f03eb479240157a362eca3213da59407776) holds no code.

## Reviewer notes

### Mechanism

mint (contracts/Maneki.sol lines 79-118) requires msg.sender == tx.origin and, while state is Status.PRESALE (line 91), requires whiteListSigningAddress to equal the ECDSA recovery of keccak256("\x19Ethereum Signed Message:\n32" + msg.sender) over _signature (lines 93-102). ECDSA.recover reverts with "ECDSA: invalid signature" when ecrecover returns address(0) (ECDSA.sol lines 26-27 and 173-176); under EIP-8151 ecrecover returns address(0) when the recovered account has real code, while an EIP-7702 delegation still recovers. The stored whiteListSigningAddress is written by setWhiteListSigningAddress, onlyOwner (lines 129-131). setSaleState, onlyOwner (lines 134-136), changes state; at block 26,438,999 state() is 2 (SALE), so the signature branch is dormant and the owner can set state back to 1 (PRESALE). owner() is 0xd1d05c8eb5fbb8f728fc9dc8f355187ec06f7aa2, an EOA with nonce 41; whiteListSigningAddress() is 0xb5ad7f03eb479240157a362eca3213da59407776, an EOA with no code and nonce 5.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Read the whole verified Maneki.sol: mint is the function that calls recover (lines 93-100); the other functions (adminMint, setBaseURI, setSaleState, withdrawAll, isApprovedForAll, price, totalSupply) do not recover a signature.
- Ruled out: The signed path is dormant at the block: state() returns 2 (SALE), which skips the PRESALE branch; the owner is a live EOA (nonce 41, no code), so setSaleState(1) can reopen presale. A dormant path a live owner can restart is still a finding, and the card states the dormancy.
- Ruled out: The whitelist signer 0xb5ad7f03eb479240157a362eca3213da59407776 holds no code at the block and has nonce 5, so it is a live EOA; an EIP-7702 delegation on it would still recover under EIP-8151.
- Ruled out: The msg.sender == tx.origin gate at line 85 is not filed here: under EIP-8141 an account with code sends its own frame transaction as tx.origin, and this gate is not filed on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
