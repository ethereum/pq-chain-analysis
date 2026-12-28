---
id: dolls-fa5cbd71-fixed-signer
format: 2
title: KLLD doll mint tickets stop if the ticket key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the signed mint or rebuild and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  name: Dolls
  code: verified
  code_url: https://etherscan.io/address/0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65612677fb94aef4d1084aebfc969c14d2034cdf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the ticket key's account free of real code, or deploy a new contract with a replaceable signer before
  moving it.
evidence_level: source
checks:
- id: const
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  line: 39
  has: address constant ticket_signer = 0xD68a149D5646277cB271E283537b8A9C60D8A32f;
  says: the ticket signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const-bytes
  bytecode: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  has: 73d68a149d5646277cb271e283537b8a9c60d8a32f
  says: the runtime code pushes the ticket signer as a constant
  for:
  - action
  - justification
  - what
- id: rec-presale
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  lines:
  - 119
  - 121
  has: require (ticket_signer == signer, "wrong signer");
  says: presaleMint recovers the signer with ecrecover and requires the constant ticket signer
  for:
  - evidence-1
  - justification
  - what
- id: wallet
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  line: 127
  has: require (msg.sender == wallet, "wrong user");
  says: a ticket is for the user wallet it names, which mints
  for:
  - whose
- id: rec-decon
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  lines:
  - 180
  - 183
  has: require (ticket_signer == signer, "wrong signer");
  says: deconstruct requires a signature of the constant ticket signer
  for:
  - evidence-1
  - what
- id: rec-recon
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  lines:
  - 210
  - 213
  has: require (ticket_signer == signer, "wrong signer");
  says: reconstruct requires a signature of the constant ticket signer
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xd68a149d5646277cb271e283537b8a9c60d8a32f'
  is: empty
  says: the ticket key's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xd68a149d5646277cb271e283537b8a9c60d8a32f'
  is: 0
  says: the ticket key has sent no transaction
  for:
  - notes
- id: owner-nonce
  nonce: '0x65612677fb94aef4d1084aebfc969c14d2034cdf'
  is: 16
  says: the owner account has sent 16 transactions
  for:
  - notes
- id: paused
  call: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused
  for:
  - evidence-2
  - what
- id: presale
  call: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  fn: presale()(bool)
  is: 'true'
  says: the presale is still on
  for:
  - what
- id: supply
  call: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no doll has been minted
  for:
  - evidence-2
  - what
- id: unpause-src
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  line: 63
  has: function unPause() external {
  says: unPause has no owner check
  for:
  - what
- id: pause-src
  source: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  file: contracts/Dolls.sol
  line: 59
  has: function pause() external {
  says: pause has no owner check
  for:
  - what
- id: unpause-anyone
  call: '0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a'
  data: '0xf7b188a5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: unPause succeeds from an arbitrary account
  for:
  - what
- id: "who-sends"
  source: "0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a"
  file: "contracts/Dolls.sol"
  line: 127
  has: "require (msg.sender == wallet, \"wrong user\");"
  says: "presaleMint acts for its sender: holders send it with the signature"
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
- who: r-fa5cbd71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dolls (KLLD): presale and free-mint tickets and deconstruct/reconstruct need a signature from
    the constant ticket key 0xD68a..A32f, with no setter or upgrade. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks
    only if that key moves to real code. Paused, in presale, nothing minted. Reader correction on the lead''s instruction
    (Stating a fact 7): the card now says any account can pause or unpause it, backed by source checks of pause()
    and unPause() (no owner check) and an eth_call of unPause() from an arbitrary account; the lead judged this
    not a funds fault. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tickets and requests require constant 0xD68a..A32f; pause() and unPause() have no owner check, shown by eth_call"
  claims: "67941560e33d41fad703a5663529562f826e3ab5200a720f19fb31f8cacab74e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ticket_signer is a constant with no setter; the contract is paused, has minted nothing and holds 0 ETH, so only refused mints, deconstructs and rebuilds are lost."
  claims: "add9ed165ff36901ae16c85ee96a4d5b881bdbc20c55612fc57701ddee85c641"
related: []
---

## What happens

This doll NFT accepts mint tickets, and requests to take a doll apart or rebuild it, only if signed by one key fixed in its code. If that key's account takes real code, these stop for good and holders can't make it vouch. It is paused, with nothing minted; anyone can unpause it.

## Evidence

- [presaleMint, deconstruct and reconstruct](https://etherscan.io/address/0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a#code) recover the signer with ecrecover and require it to equal the constant ticket_signer.
- [The contract](https://etherscan.io/address/0xfa5cbd7199f9098cb464d2ddc2c3eff7f20f533a#readContract) is paused and has a total supply of zero.

## Reviewer notes

### Mechanism

ticket_signer is a constant (Dolls.sol line 39) and appears in the runtime bytecode as a PUSH20. presaleMint (lines 117-130), deconstruct (174-202) and reconstruct (204-234) each hash the encoded ticket, call ecrecover and require the result to equal ticket_signer. presaleMint then requires msg.sender to be the wallet named in the ticket. There is no setter for the key and the contract is not a proxy, so only a new deployment changes it. At the block the contract is paused, presale is on, the phase is prereveal, totalSupply is 0, traits_contract is unset and it holds no ETH. The ticket key is an account with no code and nonce 0; the owner 0x6561...4cdf has sent 16 transactions. Amended text: holders need the key's signature and lose the signed mint or rebuild when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the ticket key: none in Dolls.sol (lines 117-234).
- Ruled out: a direct call by the key holder doing the same act: none; the owner can call stopPresale so that the paid public mint (lines 132-135) opens without a ticket, but free mints, deconstruct and reconstruct have no path without the ticket key.
- Ruled out: a fixed gas amount: the recoveries use Solidity's ecrecover, which forwards all gas.
- Ruled out: the key already having code: the ticket key has no code at the block.
- Ruled out: value at stake: the contract holds 0 ETH and has minted no tokens; the owner's drain (line 170-172) needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
