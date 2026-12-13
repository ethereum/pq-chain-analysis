---
id: spaceport-e1e8f7c0-rotate-signer-before-migrating
format: 2
title: Urbit ID owners whose accounts take real code must join spaces via a proxy
status: confirmed
severity: INFORMATIONAL
justification: Only an ID owner that moves its account to real code is refused; a management proxy it names can
  still sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  name: SpacePort
  code: verified
  code_url: https://etherscan.io/address/0xe1e8f7c0f15e8d5f9f09023695368981b27d7357#code
  copies: 2
  family: 1b4dd5e3bda2fdc3e623d6eca986164c
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 669
impact: liveness
action: Tell Urbit ID owners moving their accounts to real code to name a management proxy in Azimuth to sign their
  onboarding.
evidence_level: executed
checks:
- id: recover
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  line: 646
  has: address signer = ECDSA.recover(digest, signature);
  says: the onboarding signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  lines:
  - 647
  - 649
  has: (i_azimuth.isManagementProxy(existingUrbitId, signer));
  says: the recovered signer must be the ID's Azimuth owner or its management proxy, else InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: host-refund
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  lines:
  - 539
  - 540
  has: IERC20(i_urbitToken).safeTransfer(host, amount);
  says: removed escrow goes back to the space's host
  for:
  - whose
- id: escrow
  call: '0x91ab642dbbee7de690f541ae939776791a8ecbb8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  is: '639000000000000000000'
  says: the contract holds 639 URBIT of space escrow
  for:
  - whose
- id: tx-ad6c
  tx: '0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c'
  to: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  ok: true
  says: a real onboarding of an existing ID succeeded
  for:
  - evidence-2
- id: replay
  replay: '0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signing owner the onboarding reverts
  for:
  - evidence-2
  - what
- id: setproxy
  ref: https://github.com/urbit/azimuth/blob/bcf1d7bcf64cd73a3688434feb786be39a116819/contracts/Ecliptic.sol#L782-L788
  says: Ecliptic.setManagementProxy lets the point's owner or manager (by msg.sender) set its management proxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecliptic
  call: '0x223c067f8cf28ae173ee5cafea60ca44c335fecb'
  fn: owner()(address)
  is: '0x33EeCbf908478C10614626A9D304bfe18B78DD73'
  says: Azimuth's owner, which sets management proxies, is Ecliptic at 0x33ee...dd73
  for:
  - evidence-3
- id: setproxy-sel
  selector: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  fn: setManagementProxy(uint32,address)
  says: the live Ecliptic has setManagementProxy
  for:
  - action
  - evidence-3
- id: azimuth
  call: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  fn: getAzimuth()(address)
  is: '0x223c067F8CF28ae173EE5CafEa60cA44C335fecB'
  says: SpacePort reads owners and proxies from Azimuth at 0x223c...fecb
  for:
  - notes
- id: no-1271
  bytecode: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - notes
- id: tx-2932
  tx: '0x293263753c8db341cd81b56fc6440735a889c06637d5157a3b7c83d0e8fde35b'
  to: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  ok: true
  says: 'an onboarding succeeded at block 26,435,075: the path is open'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1e8f7c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpacePort: an existing Urbit ID joins a space only on an ECDSA signature from its Azimuth owner
    or management proxy (lines 629-649), no ERC-1271; an owner that moves to real code can name a management proxy
    through Ecliptic''s setManagementProxy first. Migration notice: INFORMATIONAL PQ-17 (re-rated from LOW). The
    EIP-8151 out-of-gas replays are this address''s separate sender-gas-limits card. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onboardExistingUrbitID accepts only the ID's owner or management proxy as ECDSA signer (recover, match); setManagementProxy names a proxy"
  claims: "7ec9a46022567ea55755dc28cdacf7f721f8c4d7c235095c694e2acf0bc90669"
related: []
---

## What happens

SpacePort onboards an existing Urbit ID into a space only with an ECDSA signature from that ID's owner or its management proxy. An owner whose account takes real code is refused; an EIP-7702 delegation keeps working, and a management proxy the owner names can sign instead.

## Evidence

- [onboardExistingUrbitID](https://etherscan.io/address/0xe1e8f7c0f15e8d5f9f09023695368981b27d7357#code) recovers the signature with ECDSA and accepts only the ID's owner or management proxy.
- A [real onboarding](https://etherscan.io/tx/0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c) reverts when replayed with real code at the signing owner's account.
- Azimuth's [setManagementProxy](https://github.com/urbit/azimuth/blob/bcf1d7bcf64cd73a3688434feb786be39a116819/contracts/Ecliptic.sol#L782-L788) lets an ID's owner or manager name the proxy key.

## Reviewer notes

### Mechanism

onboardExistingUrbitID (SpacePort.sol, lines 607-669) is called by a basket's inviter, the space owner or its management proxy (modifier, lines 270-280). It hashes the onboarding payload with the ID's nonce, recovers the signer with ECDSA (line 646) and accepts it only if it is Azimuth's owner of the ID or its management proxy (lines 647-649); the recipient must be that owner (line 629). The recipient then gets 1 URBIT from the basket's escrow. The management proxy is set in Azimuth through Ecliptic.setManagementProxy, which its owner or current manager calls directly (activePointManager uses msg.sender), so an owner with real code can name an EOA or delegated key that signs. Azimuth's owner, Ecliptic, is 0x33eecbf9...dd73 at the block and has the setManagementProxy selector. The path is open at the block: onboardings succeeded at blocks 26,374,384 and 26,435,075. The contract holds 639 URBIT of space escrow (URBIT is not priced); escrow goes back to each space's host (lines 389, 539-540).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: entry only by one's own signature: the ID's management proxy, a key its owner can replace in Azimuth, is accepted too (lines 647-648), so an owner with real code can still join.
- Ruled out: a direct path without signature for an existing ID: onboardNewUrbitID only mints new IDs through the planet dispenser (line 581); no other function adds an existing ID as a member.
- Ruled out: a separate rated lead for the reader: both family replays (0xad6c4f6d..., gas limit 159,788; 0x201595ea..., gas limit 142,144) fail out of gas under EIP-8151 alone at their senders' gas limits, which is a sender-gas-limits issue of this address, not folded into this notice.
- Ruled out: copies: the study counts 2 addresses with this code; the dossier names no other copy, so none is described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
