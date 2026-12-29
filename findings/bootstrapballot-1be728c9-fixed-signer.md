---
id: bootstrapballot-1be728c9-fixed-signer
format: 2
title: "Voters lose their share of 3 million SALT if the ballot's signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, voters can't get into the 3 million SALT airdrop; nothing replaces the key or the ballot."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  name: BootstrapBallot
  code: verified
  code_url: https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code
  copies: 2
  family: e75524be0135bb92318fbea121330abb
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Authorize every remaining Airdrop 2 wallet, or open its claims, before moving the airdrop signer's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  file: src/SigningTools.sol
  line: 26
  has: address recoveredAddress = ECDSA.recover(messageHash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
- id: signer
  source: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  file: src/SigningTools.sol
  line: 9
  has: address constant public EXPECTED_SIGNER = 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa;
  says: the trusted signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  file: src/SigningTools.sol
  line: 28
  has: return (recoveredAddress == EXPECTED_SIGNER);
  says: the recovered address must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: authorize
  source: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  file: src/launch/BootstrapBallot.sol
  lines:
  - 112
  - 122
  has: airdrop2.authorizeWallet(msg.sender, saltAmount);
  says: authorizeAirdrop2 checks the signature and then authorizes the caller in Airdrop 2
  for:
  - action
  - evidence-1
  - what
  - whose
- id: finalize
  source: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  file: src/launch/BootstrapBallot.sol
  lines:
  - 126
  - 131
  has: airdrop2.allowClaiming();
  says: finalizeAirdrop2 opens Airdrop 2 claims, with no caller restriction
  for:
  - action
- id: ad2
  call: '0x1be728c969142beea30201a609df9f3fa4caeef0'
  fn: airdrop2()(address)
  args: []
  is: '0x6AA7751A2D83C37Ae38aEade340296d612C5f1ED'
  says: this ballot's Airdrop 2 contract
  for:
  - what
- id: ballot
  call: '0x0576f30aac1277c14bd662e03a1ff29816bbe7c5'
  fn: bootstrapBallot()(address)
  args: []
  is: '0x1Be728c969142bEEa30201A609Df9f3FA4cAEEf0'
  says: the InitialDistribution names this address as the ballot Airdrop 2 accepts
  for:
  - evidence-2
  - what
- id: immutable
  source: '0x0576f30aac1277c14bd662e03a1ff29816bbe7c5'
  file: src/launch/InitialDistribution.sol
  line: 24
  has: IBootstrapBallot immutable public bootstrapBallot;
  says: the ballot address is immutable in InitialDistribution
  for:
  - what
- id: onlyballot
  source: '0x6aa7751a2d83c37ae38aeade340296d612c5f1ed'
  file: src/launch/Airdrop.sol
  line: 48
  has: require( msg.sender == address(exchangeConfig.initialDistribution().bootstrapBallot())
  says: Airdrop 2 accepts authorizeWallet only from the ballot
  for:
  - evidence-2
- id: gate
  source: '0x6aa7751a2d83c37ae38aeade340296d612c5f1ed'
  file: src/launch/Airdrop.sol
  line: 49
  has: require( claimingStartTimestamp == 0, "Cannot authorize after claiming is allowed" );
  says: no wallet can be authorized once claiming starts
  for:
  - action
  - evidence-2
  - what
- id: notstarted
  call: '0x6aa7751a2d83c37ae38aeade340296d612c5f1ed'
  fn: claimingStartTimestamp()(uint256)
  args: []
  is: '0'
  says: Airdrop 2 claiming has not started at the block
  for:
  - evidence-2
  - what
- id: held
  call: '0xe09f1b2b5e4cda876785ef02f2db95f5eee69d38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6AA7751A2D83C37Ae38aEade340296d612C5f1ED'
  is: '3000000000000000000000000'
  says: Airdrop 2 holds 3,000,000 SALT
  for:
  - what
  - whose
- id: nocode
  code: '0x1234519dca2ef23207e1ca7fd70b96f281893baa'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: "who-sends"
  source: "0x1be728c969142beea30201a609df9f3fa4caeef0"
  file: "src/launch/BootstrapBallot.sol"
  line: 117
  has: "bytes32 messageHash = keccak256(abi.encodePacked(uint256(2), block.chainid, saltAmount, msg.sender));"
  says: "authorizeAirdrop2 acts for its sender: voters send it with the signature"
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
- who: r-1be728c9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settled as before, after the refuter agreed; re-submitted for the rule that a team name carries
    a check: project dropped: no check names the team'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: authorizeAirdrop2 recovers to constant EXPECTED_SIGNER (SigningTools.sol:9,26,28); Airdrop.authorizeWallet only from this ballot, claimingStartTimestamp==0 at block; signer has no code."
  claims: "ccaa25932a6fe1e3951878eb9bda1a5812abf6091a2da81344d63c2ebd614ab5"
- who: "skylenet:T-01a2bdbf-3570-7270-af83-b1cc2c0808c3, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizeAirdrop2 compares with the constant EXPECTED_SIGNER; Airdrop 2 holds 3,000,000 SALT; only this ballot can authorize while claimingStartTimestamp is 0."
  claims: "896859ee2a94de29a0f45ea86617fad37ab2d537e47f9a67f5af6fb408e59ed2"
related: []
---

## What happens

Salty.io's Airdrop 2 holds 3 million SALT. A voter gets a share only after this ballot admits it on a signature by one key fixed in the code. If that key's account takes real code, nobody else can be admitted: they lose their share for good and can't make it vouch. Nothing replaces the key.

## Evidence

- [authorizeAirdrop2](https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code) requires a signature that recovers to a constant signer before it authorizes the caller in Airdrop 2.
- [Airdrop 2](https://etherscan.io/address/0x6aa7751a2d83c37ae38aeade340296d612c5f1ed#code) accepts new wallets only from this ballot and only until claiming starts, which it has not.

## Reviewer notes

### Mechanism

authorizeAirdrop2 (BootstrapBallot.sol, lines 112-122) hashes (2, chainid, saltAmount, msg.sender) and calls SigningTools._verifySignature, which recovers with OpenZeppelin ECDSA.recover (line 26) and compares with the constant EXPECTED_SIGNER 0x1234519D... (lines 9, 28). On success it calls airdrop2.authorizeWallet(msg.sender, saltAmount). Airdrop 2 (0x6aa7...) accepts authorizeWallet only from initialDistribution().bootstrapBallot(), which is this address and is immutable in InitialDistribution; ExchangeConfig.setContracts can be called only once. authorizeWallet requires claimingStartTimestamp == 0; at the block it is 0, and Airdrop 2 holds 3,000,000 SALT. finalizeAirdrop2 (lines 126-131) can be called by anyone after claimableTimestamp2 (1717568891, June 2024) and opens claims, which closes sign-ups for good. vote() is emptied in this redeployment, so authorizeAirdrop2 is the only signed path. The signer address has no code and nonce 0 at the block. Under EIP-8151 the key stops recovering once its account has real code; nothing in this contract or in Airdrop 2 can replace it, and neither is upgradeable. Amended text: voters need the key's signature and lose their airdrop share when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated CRITICAL: the signer is a constant, the ballot is immutable in InitialDistribution, and Airdrop 2 has no other way in and no way to send the SALT back.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or second path for the signer: _verifySignature only recovers and compares with the constant (SigningTools lines 26-28).
- Ruled out: a rated finding: OpenZeppelin ECDSA.recover forwards all gas to the precompile, and no party holds a signature already acted on; each authorization is checked and used in the same call.
- Ruled out: the vote path: vote() has an empty body in this redeployment (BootstrapBallot lines 62-83).
- Ruled out: path closed: Airdrop 2 claimingStartTimestamp is 0 at the block, so authorizeWallet still accepts calls from this ballot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: 3,000,000 SALT is claimable only by wallets this key admits, with no update path (the census on #6058).
