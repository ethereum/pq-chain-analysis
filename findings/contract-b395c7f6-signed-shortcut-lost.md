---
id: contract-b395c7f6-signed-shortcut-lost
format: 2
title: Quil Qat holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  name: wQUIL
  code: verified
  code_url: https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code
  copies: 2
  family: de764465c1e85ca50f85699488455986
  admin: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: name
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: name()(string)
  is: Quil Qat
  says: the chain names this token Quil Qat
  for:
  - what
- id: symbol
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: symbol()(string)
  is: QAT
  says: the token's symbol is QAT
  for:
  - what
- id: src-permit-decl
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 54
  has: function permit(
  says: the verified source has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-plain
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x0000000000000000000000000000000000005678'
  is: true
  says: approve works from a plain address with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: src-ecrecover
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the code recovers the permit's signer with ecrecover
  for:
  - evidence-1
- id: rec-w
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 602081039080840390855afa
  says: the verified copy has the same recovery call
  for:
  - evidence-2
- id: code-q
  code: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  is: contract
  bytes: 11197
  says: this address's runtime code is 11,197 bytes
  for:
  - evidence-2
- id: code-w
  code: '0x8143182a775c54578c8b7b3ef77982498866945d'
  is: contract
  bytes: 11197
  says: the verified copy's runtime code is also 11,197 bytes
  for:
  - evidence-2
- id: src-permit
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 69
  - 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires the named holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: totalSupply()(uint256)
  is: '99999999900000000'
  says: 999,999,999 QAT exist (8 decimals)
  for:
  - what
- id: supply-now
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: totalSupply()(uint256)
  at: 26538999
  is: '99999999900000000'
  says: the supply is unchanged at block 26,538,999
  for:
  - what
- id: owner-bal
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  is: '97424915415509645'
  says: the owner 0xcf2d5f81 holds 974,249,154.16 QAT
  for:
  - what
  - whose
- id: recent
  logs: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no QAT transfer in the 2,000 blocks to the block
  for:
  - what
- id: last-event
  logs: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 20599000
  to: 20600999
  count: 1
  says: one QAT transfer at block 20,599,754, the last event found
  for:
  - evidence-3
  - what
- id: last-tx
  tx: '0xc71ddd099838ff5b3848665bf99e6d9b3a72d6f981e9edad9e10ea04958a2256'
  to: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  ok: true
  says: a direct QAT transfer on 2024-08-24, the last event found
  for:
  - evidence-3
  - what
- id: h1
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d3a1ca84d9650abdf980eedf27185c0805764c4'
  is: '301469600097782'
  says: holder 0x9d3a1ca8 holds 3,014,696.00097782 QAT
  for:
  - what
  - whose
- id: h2
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bb063a541435f6a2de0e6d325319cb1428c677c'
  is: '258082413184109'
  says: holder 0x9bb063a5 holds 2,580,824.13184109 QAT
  for:
  - what
  - whose
- id: h3
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7c4da71dec9066f60bb02dced688f4f96f5ed23f'
  is: '256611118324501'
  says: holder 0x7c4da71d holds 2,566,111.18324501 QAT
  for:
  - what
  - whose
- id: h4
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d49ad9a9bc046c8cb69ba25f27a7fdcd3307ca6'
  is: '204447260086260'
  says: holder 0x9d49ad9a holds 2,044,472.6008626 QAT
  for:
  - what
- id: h5
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6707fe36f04e37fe71cb3fa533cd2ebb468bccec'
  is: '151476890232686'
  says: holder 0x6707fe36 holds 1,514,768.90232686 QAT
  for:
  - what
- id: h6
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f6a6b74f4a0fd501c8461251631acfdde0f27c0'
  is: '115223667702147'
  says: holder 0x4f6a6b74 holds 1,152,236.67702147 QAT
  for:
  - what
- id: h7
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf13176ece4ed8d9aa4c335cd4f247458d4863fe4'
  is: '111155846419625'
  says: holder 0xf13176ec holds 1,111,558.46419625 QAT
  for:
  - what
- id: h8
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54cced6cc1f774d18901da11e6fd79da4b4a2dec'
  is: '102258503702578'
  says: holder 0x54cced6c holds 1,022,585.03702578 QAT
  for:
  - what
- id: h9
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8bf69e5e12cf2a0fefd20e5fc6377e4714564808'
  is: '102130357040133'
  says: holder 0x8bf69e5e holds 1,021,303.57040133 QAT
  for:
  - what
- id: h10
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c4e2ad312fae86b27b4691736e8fd4aeb38595e'
  is: '101694908245602'
  says: holder 0x9c4e2ad3 holds 1,016,949.08245602 QAT
  for:
  - what
- id: h11
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb6d411f8dcfd14f26f7f562c172895e85ab1707'
  is: '101062192298924'
  says: holder 0xeb6d411f holds 1,010,621.92298924 QAT
  for:
  - what
- id: h12
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e5b2e1d4c1ec3ef4286aa0926533305e77b1dec'
  is: '101005599830293'
  says: holder 0x8e5b2e1d holds 1,010,055.99830293 QAT
  for:
  - what
- id: h13
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63a794b51f39a695a6f54d4e8c177bbb27ef89cf'
  is: '100816520786967'
  says: holder 0x63a794b5 holds 1,008,165.20786967 QAT
  for:
  - what
- id: h14
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d308e43976492929c21465e2dd7e5d6bd437fdf'
  is: '91372463849205'
  says: holder 0x0d308e43 holds 913,724.63849205 QAT
  for:
  - what
- id: h15
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9f99c2bd0b48a1db04c353ce1c43c1412f1a283'
  is: '70984887703665'
  says: holder 0xe9f99c2b holds 709,848.87703665 QAT
  for:
  - what
- id: h16
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d2a90684b70b28249d59c797dbe379aada6078a'
  is: '51017198774058'
  says: holder 0x5d2a9068 holds 510,171.98774058 QAT
  for:
  - what
- id: h17
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x883cf7f49a5202f332ee2c8226a5902ad79c2120'
  is: '50985252335942'
  says: holder 0x883cf7f4 holds 509,852.52335942 QAT
  for:
  - what
- id: h18
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0219ab3584db4b71fc90a8f861b86f2a384a7ec0'
  is: '50129064331066'
  says: holder 0x0219ab35 holds 501,290.64331066 QAT
  for:
  - what
- id: h19
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6341db4c570b0e143292bf2656dcc2a23e3ce24'
  is: '30516568025921'
  says: holder 0xe6341db4 holds 305,165.68025921 QAT
  for:
  - what
- id: h20
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aea3c962ffdf11c3ebab34d7b7c38cc71999699'
  is: '30277077410487'
  says: holder 0x9aea3c96 holds 302,770.77410487 QAT
  for:
  - what
- id: h21
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc3f859f0c9e05c4e8ea279189475048f338e4e1'
  is: '20359658254970'
  says: holder 0xcc3f859f holds 203,596.5825497 QAT
  for:
  - what
- id: h22
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4038a44b34dc6974b2d609715c00da7df845c4f9'
  is: '20356889519962'
  says: holder 0x4038a44b holds 203,568.89519962 QAT
  for:
  - what
- id: h23
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88aa96d07880aa833e67e152ff0cfa1a8ee41988'
  is: '20350743022756'
  says: holder 0x88aa96d0 holds 203,507.43022756 QAT
  for:
  - what
- id: h24
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e1ef8f53c02c864968b2decf0e21d90cff412e'
  is: '20243880501832'
  says: holder 0x96e1ef8f holds 202,438.80501832 QAT
  for:
  - what
- id: h25
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa54df51afd6e6dec8e733ec66ec9c3c2484b5f71'
  is: '20175532132741'
  says: holder 0xa54df51a holds 201,755.32132741 QAT
  for:
  - what
- id: h26
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39e424f89de1d3fcb53bc508920ad004242ae2d6'
  is: '15178626791245'
  says: holder 0x39e424f8 holds 151,786.26791245 QAT
  for:
  - what
- id: h27
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf85ea414b432d5a2d8fac0ec2c9fcc99602407c'
  is: '10176524827268'
  says: holder 0xbf85ea41 holds 101,765.24827268 QAT
  for:
  - what
- id: h28
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6581468f04e5e55876a2660b5aeabc12e3efa0'
  is: '10089838005742'
  says: holder 0x9d658146 holds 100,898.38005742 QAT
  for:
  - what
- id: h29
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0233822aea77d99a060373e9eaf9a2a16d4e4762'
  is: '10088577833796'
  says: holder 0x0233822a holds 100,885.77833796 QAT
  for:
  - what
- id: h30
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3546265fe8f9f5af95f48f8163f54cade94aa2b'
  is: '10081008556470'
  says: holder 0xe3546265 holds 100,810.0855647 QAT
  for:
  - what
- id: h31
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91005c6bab044b8faab35dcf8be7209adfc29483'
  is: '10074731509994'
  says: holder 0x91005c6b holds 100,747.31509994 QAT
  for:
  - what
- id: h32
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x137818fca031bf4c5c1607bc07cee9b4ee81a48e'
  is: '10073474166992'
  says: holder 0x137818fc holds 100,734.74166992 QAT
  for:
  - what
- id: h33
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f9879baef03a1eff4ed8c44926d9d5f64996321'
  is: '5066866065659'
  says: holder 0x4f9879ba holds 50,668.66065659 QAT
  for:
  - what
- id: h34
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa97f80c4a2dc66872eaea041bcb6b217c44518e2'
  is: '5060176780525'
  says: holder 0xa97f80c4 holds 50,601.76780525 QAT
  for:
  - what
- id: h35
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f08780f08178cc21f3afa241d007746ba42410a'
  is: '4990566138432'
  says: holder 0x0f08780f holds 49,905.66138432 QAT
  for:
  - what
- id: h36
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95632ba1b6a6b4fccfac5badb7a5282d754c7a9c'
  is: '20'
  says: holder 0x95632ba1, a Uniswap V3 pool, holds 20 base units
  for:
  - what
- id: d17
  code: '0x883cf7f49a5202f332ee2c8226a5902ad79c2120'
  is: delegation
  says: holder 0x883cf7f4 has an EIP-7702 delegation, so its permit keeps working
  for:
  - what
- id: d31
  code: '0x91005c6bab044b8faab35dcf8be7209adfc29483'
  is: delegation
  says: holder 0x91005c6b has an EIP-7702 delegation, so its permit keeps working
  for:
  - what
- id: owner-is
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: owner()(address)
  is: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  says: the token's owner() is 0xcf2d5f81, the account holding 97.4% of the supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b395c7f6-sig, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it addresses a holder (''your account'') under ''What the team can do''; AGENTS.md wants
    an action for the contract''s team. Write: ''Tell holders whose accounts take real code to call approve directly;
    permit stops for them, an EIP-7702 delegation keeps it.''; whose: ''users'' contradicts the card''s own fact
    that owner() 0xcf2d5f81 holds 97.4% of QAT; set whose to ''mixed'' (back it with owner() and the owner''s balance).
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Quil Qat (QAT; unverified, same code as the verified wQUIL): OpenZeppelin permit, ECDSA only,
    beside approve. 37 holders: the owner 0xcf2d...326f (no code) holds 97.4%, 36 others 2.6% (mixed); dormant,
    last transfer found 2024-08-24. In use under the token-supply rule. LOW -> INFORMATIONAL PQ-19, liveness, candidate.
    Refuter objected to the action''s addressee and whose; the reader applied both and resubmitted ACCEPTED.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the source's permit recovers with ecrecover and requires the named holder, no ERC-1271, approve works by direct call; the other finding here covers the mint, not the permit."
  claims: "7b56b09d2802c63b1627f3730e68a75892553a0f8d81420faa8071db97801092"
related: []
---

## What happens

Quil Qat (QAT) lets its 37 holders approve by an ECDSA permit or by a direct approve; the owner holds 97.4%. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps it. QAT is dormant: the last transfer found is from 2024-08-24.

## Evidence

- [Verified source](https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code) has permit and approve, recovers with ecrecover and holds no ERC-1271 selector.
- [Verified source](https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code) recovers the permit's signer and requires it to equal the named holder.
- [The last transfer found](https://etherscan.io/tx/0xc71ddd099838ff5b3848665bf99e6d9b3a72d6f981e9edad9e10ea04958a2256) was sent on 2024-08-24.

## Reviewer notes

### Mechanism

Verified here (contracts/wQUIL.sol and its thirdweb imports, on Etherscan); the copy wQUIL 0x8143182a775c54578c8b7b3ef77982498866945d (verified on Sourcify) runs runtime code of the same 11,197 bytes, differing byte-wise only in the immutables (own address, cached EIP-712 domain separator, name hash) and the metadata hash. Both are thirdweb ERC20SignatureMint tokens. permit (OpenZeppelin ERC20Permit, lines 54-74) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers it with ECDSA.recover (line 69) and requires the result to equal the named owner (line 70); it never asks the owner's account, and the code holds no ERC-1271 selector. approve sets the caller's allowance without a signature. Under EIP-8151 a holder whose account has real code cannot produce a recovering signature, so permit fails for it while approve and transferFrom keep working. 37 addresses hold QAT at the block: the owner 0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f holds 974,249,154.16 of 999,999,999; the rest hold 25,750,844.84, two of them through EIP-7702 delegated accounts (permit keeps working for them) and one, a Uniswap V3 QAT/WETH pool with no liquidity, holds 20 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: use: the token holds no ETH and no priced token and the dossier records no call in the 90 days to the block; a scan of all its logs in 2,000-block windows from its creation at block 20,527,996 to block 26,538,999 found 107 events, the last a transfer at block 20,599,754 (2024-08-24); not re-runnable as one check. Its supply is held by 36 addresses besides the owner, so it is in use, dormant.
- Ruled out: the holder count: balances rebuilt from all Transfer logs give 37 holders whose balances add up to the whole supply; each balance is checked at the block.
- Ruled out: the signed mint (mintWithSignature): it accepts only a request the owner signed (ERC20SignatureMint lines 75-76), and the owner can mint directly with mintTo (ERC20Base lines 49-50, 93-94) and hand over ownership with setOwner, both without a signature; it was never used here (no TokensMintedWithSignature event; the one mint was the owner's mintTo of the whole supply at block 20,528,006). The rotate-signer-before-migrating row for this address is not affected and names this card.
- Ruled out: the copy wQUIL 0x8143182a775c54578c8b7b3ef77982498866945d runs the same code; the reader has added it as its own row.
- Ruled out: the older format-1 card for this address (named wQUIL) counted the family's value and calls, which belong to the copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
