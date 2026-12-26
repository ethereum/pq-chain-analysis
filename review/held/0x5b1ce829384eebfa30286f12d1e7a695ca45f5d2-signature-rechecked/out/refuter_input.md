# The card, as a reader sees it

[HIGH] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Orchestrators lose winning tickets whose sender's account takes real code

Contract: ManagerProxy 0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2 · project livepeer
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code)

Why this severity: A winning ticket stops paying once its sender's account takes real code; a live owner can upgrade the target.

What happens: Livepeer's mainnet ticket broker pays orchestrators the winning tickets a sender signed, and checks that signature only when they redeem. A sender whose account takes real code first voids its tickets and can still withdraw its deposit. It is paused at the block; its owner can unpause it.

What the team can do: Keep it paused, or upgrade its target to ask senders with real code through ERC-1271 before unpausing it.

Evidence:
- [isValidTicketSig](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) accepts a ticket only if ECDSA recovers its sender; it asks the sender no other way.
- [withdraw](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) pays a sender's deposit and reserve to the caller after its unlock period, with no signature.
- [Every ticket and deposit function](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) reverts while the Controller is paused, as it is at the block.

# Sentences of What happens

- what-1: Livepeer's mainnet ticket broker pays orchestrators the winning tickets a sender signed, and checks that signature only when they redeem.  (checks: team, ecdsa, sigreq, redeem, payout)
- what-2: A sender whose account takes real code first voids its tickets and can still withdraw its deposit.  (checks: ecdsa, ecrecover, withdraw, locked)
- what-3: It is paused at the block; its owner can unpause it.  (checks: paused, unpause, ctl-owner, revert-fund, revert-withdraw)

# Other parts and their checks

- evidence-1: checks ecdsa, sigreq, ecrecover
- evidence-2: checks withdraw, locked
- evidence-3: checks paused-mod, paused, revert-fund, revert-withdraw, redeem
- justification: checks ecdsa, sigreq, setinfo, ctl-owner, gov-owner, gov-stage, ms-required, ms-owner-nonce
- action: checks paused, unpause, setinfo, ecdsa
- pattern PQ-15, severity HIGH, impact funds-loss, evidence level source
- facts the author states beside the tool's: {"project": "livepeer", "proxy_of": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "upgradeable": "yes", "admin": "0xfc3cbed6a3476f7616cc70f078397700136eebfd"}

# The author's checks, as run

- [ok] ecdsa: isValidTicketSig recovers the signer with ECDSA and requires it to be the ticket's sender
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [1209, 1210], "has": "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_ticketHash), _sig);"}
    found: TicketBroker.sol lines 1209-1210 (the run's source cache): address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_ticketHash), _sig); return signer != address(0) && _sender 
- [ok] sigreq: a winning ticket is accepted only with a valid sender signature
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [1173, 1176], "has": "isValidTicketSig(_ticket.sender, _sig, _ticketHash),"}
    found: TicketBroker.sol lines 1173-1176 (the run's source cache): require( isValidTicketSig(_ticket.sender, _sig, _ticketHash), "invalid signature over ticket hash" );
- [ok] ecrecover: the recovery ends in the ecrecover precompile
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "line": 833, "has": "return ecrecover(hash, v, r, s);"}
    found: TicketBroker.sol lines 833-833 (the run's source cache): return ecrecover(hash, v, r, s);
- [ok] redeem: redeemWinningTicket checks the ticket and its signature at redemption, when the system is not paused
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [963, 975], "has": "requireValidWinningTicket(_ticket, ticketHash, _sig, _recipientRand);"}
    found: TicketBroker.sol lines 963-975 (the run's source cache): function redeemWinningTicket( Ticket memory _ticket, bytes memory _sig, uint256 _recipientRand ) public whenSystemNotPau
- [ok] payout: a redeemed ticket's value is credited to the recipient's fees
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [1273, 1282], "has": "bondingManager().updateTranscoderWithFees("}
    found: TicketBroker.sol lines 1273-1282 (the run's source cache): function winningTicketTransfer(address _recipient, uint256 _amount, bytes memory _auxData) internal { (uint256 creationR
- [ok] withdraw: withdraw pays the caller's deposit and reserve after its unlock, with no signature
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [1062, 1084], "has": "withdrawTransfer(msg.sender, deposit.add(reserve));"}
    found: TicketBroker.sol lines 1062-1084 (the run's source cache): function withdraw() public whenSystemNotPaused { Sender storage sender = senders[msg.sender]; uint256 deposit = sender.d
- [ok] locked: a sender stays locked, and its tickets redeemable, until its withdraw round
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [1189, 1190], "has": "return _sender.withdrawRound == 0 || roundsManager().currentRound() < _sender.withdrawRound;"}
    found: TicketBroker.sol lines 1189-1190 (the run's source cache): function isLocked(Sender memory _sender) internal view returns (bool) { return _sender.withdrawRound == 0 || roundsManag
- [ok] paused-mod: whenSystemNotPaused reverts while the Controller is paused
    {"source": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808", "file": "TicketBroker.sol", "lines": [146, 147], "has": "require(!controller.paused(), \"system is paused\");"}
    found: TicketBroker.sol lines 146-147 (the run's source cache): modifier whenSystemNotPaused() { require(!controller.paused(), "system is paused");
- [ok] paused: the Controller is paused at the block
    {"call": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] revert-fund: funding a deposit through the proxy reverts as paused
    {"call": "0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2", "fn": "fundDeposit()()", "value": 1, "from": "0xf410be5d9c64d4280091457355c0883324eb79a5", "reverts_with": "system is paused"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: system is paused', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
- [ok] revert-withdraw: withdraw through the proxy reverts as paused
    {"call": "0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2", "fn": "withdraw()()", "reverts_with": "system is paused"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: system is paused', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
- [ok] unpause: the Controller's owner can unpause it
    {"source": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "file": "Controller.sol", "lines": [82, 83], "has": "function unpause() onlyOwner whenPaused public {"}
    found: Controller.sol lines 82-83 (the run's source cache): function unpause() onlyOwner whenPaused public { paused = false;
- [ok] setinfo: the Controller's owner can register a new target address for an id
    {"source": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "file": "Controller.sol", "lines": [123, 124], "has": "function setContractInfo(bytes32 _id, address _contractAddress, bytes20 _gitCommitHash) external onlyOwner {"}
    found: Controller.sol lines 123-124 (the run's source cache): function setContractInfo(bytes32 _id, address _contractAddress, bytes20 _gitCommitHash) external onlyOwner { registry[_i
- [ok] ctl-owner: the Controller's owner is Livepeer's Governor
    {"call": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "fn": "owner()(address)", "is": "0xfc3cbed6a3476f7616cc70f078397700136eebfd"}
    found: 0xfc3cbed6a3476f7616cc70f078397700136eebfd
- [ok] gov-owner: the Governor's owner is a multisig
    {"call": "0xfc3cbed6a3476f7616cc70f078397700136eebfd", "fn": "owner()(address)", "is": "0x04746b890d090ae3c4c5df0101cfd089a4faca6c"}
    found: 0x04746b890d090ae3c4c5df0101cfd089a4faca6c
- [ok] gov-stage: the Governor's owner stages the updates it executes
    {"source": "0xfc3cbed6a3476f7616cc70f078397700136eebfd", "file": "Governor.sol", "line": 182, "has": "function stage(Update memory _update, uint256 _delay) public onlyOwner {"}
    found: Governor.sol lines 182-182 (the run's source cache): function stage(Update memory _update, uint256 _delay) public onlyOwner {
- [ok] ms-required: the multisig needs three confirmations
    {"call": "0x04746b890d090ae3c4c5df0101cfd089a4faca6c", "fn": "required()(uint256)", "is": 3}
    found: 3
- [ok] ms-owner-nonce: a multisig owner has sent transactions
    {"nonce": "0xf410be5d9c64d4280091457355c0883324eb79a5", "min": 1}
    found: 82
- [ok] target: the Controller names 0x6f582e2b as TicketBrokerTarget
    {"call": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "fn": "getContract(bytes32)(address)", "args": ["0xf16f832ef171c8058cbd4a32de7d27c32a1a1ad90bb091b4b7f376f1d95ee254"], "is": "0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808"}
    found: 0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808
- [ok] proxy-id: the proxy's target id is keccak256("TicketBrokerTarget")
    {"call": "0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2", "fn": "targetContractId()(bytes32)", "is": "0xf16f832ef171c8058cbd4a32de7d27c32a1a1ad90bb091b4b7f376f1d95ee254"}
    found: 0xf16f832ef171c8058cbd4a32de7d27c32a1a1ad90bb091b4b7f376f1d95ee254
- [ok] proxy-ctl: the proxy's Controller is 0xf96d54e4
    {"call": "0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2", "fn": "controller()(address)", "is": "0xf96d54e490317c557a967abfa5d6e33006be69b3"}
    found: 0xf96d54e490317c557a967abfa5d6e33006be69b3
- [ok] proxy-fallback: the proxy delegate-calls the target the Controller names
    {"source": "0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2", "file": "ManagerProxy.sol", "line": 227, "has": "address target = controller.getContract(targetContractId);"}
    found: ManagerProxy.sol lines 227-227 (the run's source cache): address target = controller.getContract(targetContractId);
- [skip] team: Livepeer's own docs name this address its mainnet TicketBroker proxy, paused since the Confluence upgrade
    {"ref": "https://github.com/livepeer/docs/blob/e874eb665b02ef0f1190239d0775854d1a3d32fd/references/contract-addresses.mdx#L96-L97"}
    found: a written record, not re-run
- [ok] minter: the Controller names 0x8dddb96c as Minter
    {"call": "0xf96d54e490317c557a967abfa5d6e33006be69b3", "fn": "getContract(bytes32)(address)", "args": ["0x6e58ad548d72b425ea94c15f453bf26caddb061d82b2551db7fdd3cefe0e9940"], "is": "0x8dddb96cf36ac8860f1de5c7c4698fd499fab405"}
    found: 0x8dddb96cf36ac8860f1de5c7c4698fd499fab405
- [ok] minter-eth: the Minter holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8dddb96cf36ac8860f1de5c7c4698fd499fab405"], "is": 0}
    found: 0
- [ok] proxy-eth: the proxy holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2"], "is": 0}
    found: 0
