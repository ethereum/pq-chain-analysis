---
id: testpara-82a29ef4-rotate-signer-before-migrating
format: 2
title: Closed whitelist mint of a test NFT stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82a29ef49f5b953161259b98191838b216ecda55'
  name: TestPara
  code: verified
  code_url: https://etherscan.io/address/0x6fbc4545e2daa749dae248196cdcf4c1dca33efe#code
  proxy_of: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  copies: 1
  upgradeable: 'yes'
  admin: '0x82a3d79c92ac43e679f10c69830c51fac5a13fff'
value:
  usd: 20
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setDesignatedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  file: contracts/utils/parallabsWhitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, parallabs.signature);
  says: the whitelist signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  file: contracts/TestPara.sol
  line: 194
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: wlListMint requires the recovered address to equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  file: contracts/TestPara.sol
  lines:
  - 276
  - 279
  has: function setDesignatedSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid
    Address Provided"); designatedSigner = _signer; }
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settime
  source: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  file: contracts/TestPara.sol
  lines:
  - 340
  - 342
  has: function setWLEndTime(uint _time) external onlyOwner { wlList.endTime = _time; }
  says: the owner can move a sale window's end time
  for:
  - what
- id: owner
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the owner who can replace the signer and reopen the sale
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eoa
  nonce: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: 136
  says: the owner is an account that has sent 136 transactions
  for:
  - justification
- id: signer
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: designatedSigner()(address)
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the signer the whitelist mints check at the block
  for:
  - what
- id: signer-eoa
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: og1
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: ogList1()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661580900
  - 1661581800
  - 13
  - 2
  - 1000000000000000
  says: the first OG window ended at 1661581800, 27 August 2022
  for:
  - evidence-2
  - what
- id: og2
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: ogList2()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661581800
  - 1661597100
  - 0
  - 20
  - 1000000000000000
  says: the second OG window ended at 1661597100, 27 August 2022
  for:
  - evidence-2
  - what
- id: wl
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: wlList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661583600
  - 1661584200
  - 39
  - 1
  - 2000000000000000
  says: the whitelist window ended at 1661584200, 27 August 2022
  for:
  - evidence-2
  - what
- id: pb
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: pbList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661604300
  - 1661617800
  - 58
  - 2
  - 1000000000000000
  says: the public window ended at 1661617800, 27 August 2022
  for:
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time, after every window's end
  for:
  - what
- id: withdraw
  source: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  file: contracts/TestPara.sol
  lines:
  - 247
  - 250
  has: function withdraw() external onlyOwner { require(treasury != address(0), "Treasury address not set"); treasury.transfer(address(this).balance);
    }
  says: the owner sends the mint fees to the treasury
  for:
  - whose
- id: treasury
  call: '0x82a29ef49f5b953161259b98191838b216ecda55'
  fn: treasury()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the treasury is the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82a29ef49f5b953161259b98191838b216ecda55'
  is: 11000000000000000
  says: the proxy holds 0.011 ETH
  for:
  - evidence-2
  - whose
- id: impl
  storage: '0x82a29ef49f5b953161259b98191838b216ecda55'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006fbc4545e2daa749dae248196cdcf4c1dca33efe'
  says: the EIP-1967 implementation slot names TestPara
  for:
  - proxy_of
- id: adminslot
  storage: '0x82a29ef49f5b953161259b98191838b216ecda55'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000082a3d79c92ac43e679f10c69830c51fac5a13fff'
  says: the EIP-1967 admin slot names a ProxyAdmin
  for:
  - admin
  - upgradeable
- id: pa-owner
  call: '0x82a3d79c92ac43e679f10c69830c51fac5a13fff'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the ProxyAdmin's owner is the same account as the contract's owner
  for:
  - admin
  - upgradeable
- id: pa-impl
  call: '0x82a3d79c92ac43e679f10c69830c51fac5a13fff'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x82a29ef49f5b953161259b98191838b216ecda55'
  is: '0x6fbc4545e2daa749dae248196cdcf4c1dca33efe'
  says: the ProxyAdmin manages this proxy
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-82a29ef4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestPara NFT proxy (copy in use of 0x6fbc4545): whitelist mints need the designatedSigner''s
    ECDSA signature, no ERC-1271; the live owner can replace it and reopen the ended windows. PQ-17 migration notice,
    INFORMATIONAL. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist mints compare ECDSA with designatedSigner; setDesignatedSigner and time setters owner-only; owner EOA 136 txs"
  claims: "9c1129ffd667552b189f54bd0ef43c14616a5234ebfc02f5180164669a81739f"
related: []
---

## What happens

This test NFT's whitelist mints need an ECDSA signature from a signer the owner sets. Every sale window closed on 27 August 2022; the owner can reopen them. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [wlListMint](https://etherscan.io/address/0x6fbc4545e2daa749dae248196cdcf4c1dca33efe#code) requires the recovered signer to equal designatedSigner; setDesignatedSigner lets the owner replace it.
- The [sale windows](https://etherscan.io/address/0x82a29ef49f5b953161259b98191838b216ecda55#readProxyContract) all ended in August 2022, and the contract holds 0.011 ETH of mint fees.

## Reviewer notes

### Mechanism

The address is a transparent proxy for TestPara. ogList1Mint, ogList2Mint and wlListMint (TestPara.sol lines 119-213) each require getSigner(_whitelist) == designatedSigner; getSigner hashes the buyer address and list type as EIP-712 data and returns ECDSAUpgradeable.recover (parallabsWhitelist.sol line 43), which has no ERC-1271 branch. setDesignatedSigner (line 276) lets the owner, an EOA that has sent 136 transactions, set any non-zero signer. The signer at the block is an EOA. The contract is not paused, but every list's endTime is in August 2022; the owner can set new start and end times (setOG1StartTime and the other setters, lines 296-373) and toggle the pause. publicMint needs no signature. 32 tokens are minted. The proxy admin is a ProxyAdmin whose owner is the same EOA, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner uses ECDSAUpgradeable.recover only (parallabsWhitelist.sol line 43).
- Ruled out: a closed path: the owner is an EOA with 136 transactions and can reopen every window with the time setters, so the path is dormant, not closed for good.
- Ruled out: the implementation 0x6fbc4545 used on its own: this card is about the initialized proxy, with its own owner, signer, supply and balance.
- Ruled out: a break with nobody migrating: the recovery uses all gas forwarded by OpenZeppelin's ECDSA, no fixed gas amount; the dossier lists no replays.
- Ruled out: withdraw sends the balance to the treasury with a 2,300-gas transfer; the treasury is the owner's EOA, and the owner can change it with setTreasury, so that is a matter for the owner's own migration, not this signer notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
