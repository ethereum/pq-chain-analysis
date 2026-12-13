---
id: sponsoredoftsrcperiphery-c80b2674-rotate-signer-before-migrating
format: 2
title: Sponsored USDT0 deposits stop if the quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer moves to real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  name: SponsoredOFTSrcPeriphery
  code: verified
  code_url: https://etherscan.io/address/0xc80b267469d509ae45df65845b291cbbe1945cb9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb524735356985d2f267fa010d681f061dff03715'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the quote signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: validate
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  line: 179
  has: if (!QuoteSignLib.isSignatureValid($.signer, quote.signedParams, signature)) {
  says: deposit checks the quote signature against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  line: 180
  has: revert IncorrectSignature();
  says: a quote that fails the check reverts the deposit
  for:
  - evidence-1
  - what
- id: eq
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  lines:
  - 58
  - 63
  has: return recoverSigner(p, signature) == expectedSigner;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  lines:
  - 49
  - 54
  has: return digest.recover(signature);
  says: the signer is recovered with ECDSA from the quote hash
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: pull
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  line: 113
  has: IERC20(TOKEN).safeTransferFrom(msg.sender, address(this), quote.signedParams.amountLD);
  says: a deposit pulls the token from the depositor
  for:
  - what
- id: token
  call: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  fn: TOKEN()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token sent is USDT
  for:
  - notes
- id: setsigner
  source: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 193
  - 194
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner, for the owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  fn: signer()(address)
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the stored quote signer
  for:
  - notes
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the quote signer has no code
  for:
  - justification
- id: owner
  call: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  fn: owner()(address)
  is: '0xb524735356985d2f267fa010d681f061dff03715'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a multisig needing 3 signatures
  for:
  - action
  - evidence-2
- id: safe-version
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - evidence-2
- id: safe-nonce
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: nonce()(uint256)
  is: '495'
  says: the owner Safe has executed 495 transactions, so it is in use
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  is: '0'
  says: the contract holds no USDT
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: tx
  tx: '0x02fe121e53154fde7f0d95f8d654c5111636f12ac56f9da25484e7e53757ceed'
  to: '0xc80b267469d509ae45df65845b291cbbe1945cb9'
  ok: true
  says: a successful deposit (selector 0x4982e57b) to this contract
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c80b2674, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: SponsoredOFTSrcPeriphery USDT0 deposits need a quote from one stored signer;
    live; owner 3-of-5 Safe can setSigner; same signer as sponsoredcctpdstperiphery-de589398 (link at filing); refuter
    agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sponsored USDT0 deposits stop if the quote signer moves to real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers th"
  claims: "feee818cd56729dac2cbafb67bf5cae8a6c5ba27491fd5efb3d7a9ae00a68d34"
related: [sponsoredcctpdstperiphery-de589398-rotate-signer-before-migrating]
---

## What happens

Each USDT deposit through this contract needs a quote signed by one stored signer key, checked with ECDSA. If that key's account moves to real code, every deposit reverts until the owner sets a new signer; an EIP-7702 delegation keeps working. The contract holds no funds between deposits.

## Evidence

- The [verified source](https://etherscan.io/address/0xc80b267469d509ae45df65845b291cbbe1945cb9#code) recovers the quote signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xc80b267469d509ae45df65845b291cbbe1945cb9#code) replaces the key and can only be called by the owner, a 3-of-5 Safe multisig.
- A [deposit](https://etherscan.io/tx/0x02fe121e53154fde7f0d95f8d654c5111636f12ac56f9da25484e7e53757ceed) through this signed path succeeded.

## Reviewer notes

### Mechanism

deposit (SponsoredOFTSrcPeriphery.sol line 92) calls _validateQuote, which passes the stored signer to QuoteSignLib.isSignatureValid (line 179) and reverts IncorrectSignature on a mismatch (line 180). isSignatureValid compares recoverSigner == expectedSigner (QuoteSignLib line 60); recoverSigner calls OpenZeppelin 4.9 ECDSA.recover (line 51), which calls ecrecover (ECDSA.sol line 139). The other guards are per quote: deadline, srcEid equal to the immutable SRC_EID 30101, and an unused nonce; there is no pause or global flag. On success the contract pulls amountLD of USDT from msg.sender (line 113) and sends it through the OFT messenger in the same call. setSigner (lines 193-194) is onlyOwner; the owner is a Safe 1.3.0 with threshold 3 and 5 owners, Safe nonce 495. The signer 0xddb1…0afe has no code and account nonce 0 (it signs quotes off chain). The same signer key is stored by SponsoredCCTPDstPeriphery 0xde58…33f4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: QuoteSignLib uses ECDSA.recover only and compares addresses (lines 51, 60); no isValidSignature call in the sources.
- Ruled out: a pause or closed path: _validateQuote checks only the signature, deadline, source endpoint and nonce (lines 177-191); a deposit succeeded in tx 0x02fe121e…7ceed.
- Ruled out: an unreachable owner: owner() is a Safe 1.3.0 multisig, 3 of 5, which has executed 495 transactions.
- Ruled out: a gas issue: the dossier lists no replays for this code and the recovery forwards all gas through the OpenZeppelin library.
- Ruled out: project: the source comment mentions Across-supported flows but does not name the team that runs this address, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
