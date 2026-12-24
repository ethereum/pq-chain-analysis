---
id: airdrop-2e424a49-fixed-signer
format: 2
title: DappRadar airdrop claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e424a4953940ae99f153a50d0139e7cd108c071'
  name: Airdrop
  label: 'DappRadar: Airdrop Claim'
  code: verified
  code_url: https://etherscan.io/address/0x2e424a4953940ae99f153a50d0139e7cd108c071#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7dd363c482272b9395a183f7d48fa1de98778df'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code, or deploy a new airdrop with a new signer before moving
  it.
evidence_level: source
checks:
- id: recover
  source: '0x2e424a4953940ae99f153a50d0139e7cd108c071'
  file: contracts/Airdrop.sol
  line: 69
  has: 'require(ECDSA.recover(message, _signature) == claimSigner, "RadarAirdrop: invalid signature");'
  says: a claim needs an ECDSA signature that recovers to claimSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x2e424a4953940ae99f153a50d0139e7cd108c071'
  file: contracts/Airdrop.sol
  line: 19
  has: address immutable public claimSigner;
  says: the claim signer is fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reserve-pull
  source: '0x2e424a4953940ae99f153a50d0139e7cd108c071'
  file: contracts/Airdrop.sol
  line: 72
  has: token.safeTransferFrom(reserveAddress, _recipient, _amount);
  says: claimed tokens come from the operator's reserve
  for:
  - what
  - whose
- id: signer-eoa
  code: '0xabcb1b67c89b6afd843cfb3f3752d45c793383ab'
  is: empty
  says: the claim signer has no code at the block
  for:
  - justification
- id: allowance
  call: '0x44709a920fccf795fbc57baa433cc3dd53c44dbe'
  fn: allowance(address,address)(uint256)
  args:
  - '0xc57ac421d34d67252c71bc0bd18ea63a694b89f4'
  - '0x2e424a4953940ae99f153a50d0139e7cd108c071'
  is: '0'
  says: the reserve gives this airdrop no RADAR allowance at the block
  for:
  - what
- id: "who-sends"
  source: "0x2e424a4953940ae99f153a50d0139e7cd108c071"
  file: "contracts/Airdrop.sol"
  line: 74
  has: "emit TokenClaimed(msg.sender, _recipient, _amount);"
  says: "claimTokens acts for its sender: the user sends it with the signature"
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
- who: r-2e424a49, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DappRadar airdrop (verified): RADAR claims need a signature from a key fixed at deployment (0xabcb...83ab,
    plain, nonce 0), no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL PQ-17; claims already revert today
    (the reserve gives it no allowance), which the card says. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens requires ECDSA.recover == immutable claimSigner (Airdrop.sol:19,69); the contract has no setter or ERC-1271 path, the signer has no code and the allowance is 0"
  claims: "e28b064dc8500a900de69ade3fd1b7e327d7dc073f126354834e591ac6262b05"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the airdrop; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "59b79a92b851aa528908bf45a5733c5169ec852f17e855ee7415df7c48426d49"
related: []
---

## What happens

This airdrop pays RADAR from a reserve to a recipient when the claim carries an ECDSA signature by a signer fixed at deployment. If that signer's account takes real code, every claim fails. Claimants cannot make it vouch. The reserve gives it no allowance now, so claims already fail.

## Evidence

- [claimTokens](https://etherscan.io/address/0x2e424a4953940ae99f153a50d0139e7cd108c071#code) requires the recovered address to equal the immutable claimSigner.

## Reviewer notes

### Mechanism

claimTokens (Airdrop.sol lines 56-75) hashes recipient and amount, requires ECDSA.recover(message, signature) == claimSigner (line 69), then pulls the amount from reserveAddress with safeTransferFrom (line 72). claimSigner is immutable (line 19), set in the constructor; the contract has no setter and no upgrade path. Under EIP-8151 a claimSigner with real code recovers nothing, so claimTokens reverts. At the block the contract is not paused, the signer 0xabcb...83ab has no code and nonce 0, and the RADAR allowance of the reserve to this contract is 0, so claims fail today until the reserve approves again. Amended text: claimants send the key's signature and lose the airdrop when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or alternative claim path: the contract has only claimTokens and pause (lines 56-83).
- Ruled out: a setter or upgrade for claimSigner: it is immutable and the contract is not a proxy.
- Ruled out: locked funds: the contract holds nothing; tokens stay in the reserve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
