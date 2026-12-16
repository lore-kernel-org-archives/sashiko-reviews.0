Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418946;
	b=Fv5tpCyDDQzqtyWB5Rqo/ZC9ohSkRgcaS1uutgkz5rmpKJQjDyYlDfdtG0mBIk2tRJ/q
	 QL64EGn3dqFz6CkRtL7ycfRc0DVsR7TBX8RIEY3jhhTkHX2f7HBPVzOWubQCxILoknCO/
	 8O4D8uwyl0Hbd8o6nbqLjpBINJaIiKp+4uttCfQkDqctBBIhRC8n1Lpy6OmEj2HLadNmL
	 a7n+FLd25WzP9xNUfmsan+3TRoFDXAbq60knGpA9aUlDczQBlgZb0IPS5W3bix+IzkGVt
	 mqYpe+S4jdiRJn2s0PDDXLGKP0Mw+U0bl+vRM670nOB8Sk8o03toHhZqNwe3umFjiYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418946;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eHONZ1CNpZt+ouY1wsxi9454hxsA1FHu7oGyY4ctm04=;
	b=PtSLx2zCktxB6aP6UXFlNeunTvHeg8SXwWLIw2NloiMinCryVWbdWw4K5E/bUP7xOZq/
	 dYwiCS+pnWTUto6v6lJtlProgMyZrQ4kbsgnHfL3u0JXAIXEy2lBn9wd5HKaw3YyZY08F
	 7gBTfyEaNPBq16N8lqaUJVcqFwf4aoFnwbPWy1TEUIJ+BmY9r9ZgAXTdjbBlNVx9xnOCD
	 9NxGZB5uzqaAMA8Ao6YAgH4VJ6jdiHk/cFd7h3mER9iFQGb47PNb/vCJ+mo0xS1pFHeP4
	 Buu2wgABekiaR3nio7U57qlHL8NqRgmMXMBy+reb7VB8MC+j4yr/1Nz1MW9cjkEEaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842FE606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436261|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00639145-0.00056044-0.993048;FP=16030475173746581106|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPNgfYK_1797418936;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPNgfYK_1797418936 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 19:02:17 +0800
Message-ID: <2d089820-fce8-4a22-9970-1ed6f5380ded@motor-comm.com>
Date: Wed, 16 Dec 2026 19:02:15 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-7-kyle.switch@motor-comm.com>
 <sashiko-outbox-272329@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272329@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] net: dsa: yt922x_dsa_port_change_mtu() rejects standard and
>    raised MTUs
> - [Medium] net: dsa: yt922x_dsa_port_change_mtu() clobbers global MTU
>    registers
> - [Medium] net: dsa: yt922x_port_up() unconditionally enables FC_AN and
>    LINK_AN
> - [Medium] net: dsa: yt922x_port_up()/down() trigger W1C FORCE_OP via
>    RMW
> - [Medium] net: dsa: motorcomm: yt922x_pcs_get_state() ignores USXGMII
>    an_complete
> - [Low] net: dsa: yt922x_dsa_teardown() unregisters unregistered devlink
>    resources
> - [Low] net: dsa: motorcomm: commit message contradicts diff ops and PCS
>    modes
> - [Low] net: dsa: motorcomm: missing reg_lock unlock on error in
>    yt922x_pcs_config()
> --
>
> commit a0b8450e03332149e6d559f962528bc0670169ac
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: Add support for Motorcomm YT922x
>
> This commit adds DSA switch and PCS support for the Motorcomm YT9224
> switch to the motorcomm driver, along with shared speed and chip
> detection updates.
>
>> New functionality:
>> - Add four dsa_switch_ops for the YT9224.
>> - Implement a full phylink_mac_ops set (mac_config, mac_link_up,
>>    mac_link_down, mac_select_pcs).
>> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>>    2500BASE-X and USXGMII.
> [Severity: Low]
> Does the commit message match the diff here?  yt922x_dsa_switch_ops
> populates seven callbacks rather than four (also adding .port_max_mtu,
> .port_change_mtu, and .teardown), and both pcs-922x.c and chip.c also
> implement PHY_INTERFACE_MODE_100BASEX.
>
next patch will update the commit message.
>> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
>> index 5a811b53ad0a1..c4f928748cda1 100644
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
> [ ... ]
>
>> @@ -2692,6 +2711,539 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
>>   	.setup			= yt921x_dsa_setup,
>>   };
>>   
>> +static int yt922x_port_down(struct yt921x_priv *priv, int port)
>> +{
>> +	u32 mask;
>> +	int res;
>> +
>> +	/* mac force down */
>> +	mask = YT922X_PORT_LINK | YT922X_PORT_RX_MAC_EN |
>> +	YT922X_PORT_TX_MAC_EN | YT922X_PORT_LINK_AN;
>> +	res = yt921x_reg_clear_bits(priv, YT922X_PORTn_CTRL(port), mask);
>> +	if (res)
>> +		return res;
>> +	/*
>> +	 * Need force op to make soft configuration effective
>> +	 * FORCE_OP is write-1-to-clear (W1C)
>> +	 */
>> +	mask = YT922X_PORT_FORCE_OP;
>> +	res = yt921x_reg_set_bits(priv, YT922X_PORTn_CTRL(port), mask);
>> +	if (res)
>> +		return res;
>> +
>> +	return 0;
>> +}
> [Severity: Medium]
> Can yt921x_reg_set_bits() skip the write to YT922X_PORT_FORCE_OP here and
> in yt922x_port_up()?
>
> yt921x_reg_set_bits() calls yt921x_reg_update_bits(), which reads the
> register and skips yt921x_reg_write() when the value is unchanged.  If
> this W1C bit reads back as 1, the strobe write is elided and the port
> configuration will not take effect; the preceding RMW also omits
> YT922X_PORT_FORCE_OP from its mask, so a read-back 1 would be written
> back prematurely during the config update.  Issuing an explicit
> yt921x_reg_write() avoids RMW write elision.
>
> [ ... ]
 From my perspective, there's no problem — this bit is self-clearing to 0.
>> +	/*
>> +	 * Self-negotiation: the LINK/AN bits in ctrl are set based to inband.
>> +	 * Forced mode: set LINK, keep the AN bit at 0 and clear it via the mask
>> +	 */
>> +	if (pp->serdes && pp->inband) {
>> +		ctrl |= YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
>> +	} else {
>> +		ctrl |= YT922X_PORT_LINK;
>> +		mask |= YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
>> +	}
> [Severity: Medium]
> As reported by Jakub Kicinski on v17 [1], should YT922X_PORT_FC_AN and
> YT922X_PORT_LINK_AN depend on more than pp->inband?
>
> yt922x_pcs_config() sets pp->inband from neg_mode &
> PHYLINK_PCS_NEG_INBAND, which is true for both
> PHYLINK_PCS_NEG_INBAND_ENABLED and PHYLINK_PCS_NEG_INBAND_DISABLED, and
> ignores permit_pause_to_mac.  Enabling FC_AN unconditionally overrides
> manual pause settings (ethtool -A) and breaks SGMII/USXGMII pause
> resolution; for PHYLINK_PCS_NEG_INBAND_DISABLED, BMCR_ANENABLE is cleared
> while FC_AN and LINK_AN are still enabled and YT922X_PORT_LINK is
> omitted.  In pcs-921x.c, yt921x_serdes_config() gates pause
> autonegotiation on neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED,
> permit_pause_to_mac, and interface != PHY_INTERFACE_MODE_SGMII.
>
> [ ... ]
>
will fix in next patch.
>> +static int yt922x_dsa_port_change_mtu(struct dsa_switch *ds, int port,
>> +				      int new_mtu)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +	struct dsa_port *dp = dsa_to_port(ds, port);
>> +	int frame_size;
>> +	int index = 0;
>> +	int data = 0;
>> +	int res;
>> +
>> +	frame_size = new_mtu + ETH_HLEN + ETH_FCS_LEN;
>> +	if (dsa_port_is_cpu(dp))
>> +		frame_size += YT921X_TAG_LEN;
>> +
>> +	/*
>> +	 * The final frame_size only supports multiples of 1024,
>> +	 * and larger than 2048.
>> +	 */
>> +	if ((frame_size % 1024) != 0 || frame_size < 2048)
>> +		return -EINVAL;
> [Severity: High]
> Does this alignment check break default 1500-byte MTU setup and prevent
> every MTU increase from succeeding?
>
> During probe, dsa_user_create() calls dsa_user_change_mtu() with
> ETH_DATA_LEN (1500), which passes frame_size 1526 on the CPU port and
> fails with -EINVAL; DSA then rolls the conduit MTU back to 1500, dropping
> full-size tagged frames.  At runtime, dsa_user_change_mtu() calls
> port_change_mtu() with the same new_mtu on both the CPU port
> (new_mtu + 26) and the user port (new_mtu + 18), which differ by 8 and
> can never both be multiples of 1024, so no MTU increase (including
> port_max_mtu = 9190) can succeed.  Rounding frame_size up to at least
> 2048 and to a 1024-byte multiple for the XGMAC watchdog register would
> allow valid MTUs to work.
>
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt921x_reg_update_bits(priv,
>> +				     YT922X_JUMBO_CTRL_REG,
>> +				     YT922X_JUMBO_SIZE_M,
>> +				     YT922X_JUMBO_SIZE(frame_size));
>> +	if (res)
>> +		goto out;
>> +
>> +	if (port == YT922X_SDS0 || port == YT922X_SDS1) {
>> +		if (port == YT922X_SDS1)
>> +			index = 1;
>> +
>> +		/* bit4: means the configuration has taken effect */
>> +		data = ((frame_size / 1024) - 2) | (1 << 4);
>> +		res = yt921x_reg_update_bits(priv,
>> +					     YT922X_XGMAC_WATCHDOG_REG(index),
>> +					     YT922X_XGMAC_WDOG_M,
>> +					     YT922X_XGMAC_WDOG(data));
>> +	} else {
>> +		res = yt921x_reg_update_bits(priv,
>> +					     YT922X_GAC_GLOBAL_REG,
>> +					     YT922X_GMAC_GLOBAL_M,
>> +					     YT922X_GMAC_GLOBAL(frame_size));
>> +	}
> [Severity: Medium]
> Can a per-port MTU change clobber the global frame-size registers for
> other ports?
>
> dsa_user_change_mtu() calls port_change_mtu() for the CPU port first
> (including the 8-byte tag) and then for the user port (without the tag),
> so the user-port call immediately overwrites YT922X_JUMBO_CTRL_REG (and
> YT922X_GAC_GLOBAL_REG if the CPU port is a GMAC port) with a smaller
> frame_size, and lowering any port's MTU shrinks the limit for higher-MTU
> ports.  Tracking per-port frame sizes and programming the global
> registers with the maximum across ports would avoid silent packet drops.
>
> [ ... ]

I completely agree with your opinion. The next version will fix this issue:

it will not use multiples of 1K as the check submission,

it will also support non-integer-multiple inputs, and it will adopt the

CPU port's default maximum MTU, supporting MTU configuration only

for user and DSA ports.

>> +static void yt922x_dsa_teardown(struct dsa_switch *ds)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +
>> +	dsa_devlink_resources_unregister(ds);
>> +
>> +	if (priv->mbus_int)
>> +		yt921x_mbus_int_cleanup(priv);
>> +}
> [Severity: Low]
> Is dsa_devlink_resources_unregister() needed here?  yt922x_dsa_setup()
> never registers any devlink resources, so this teardown call is unpaired.
okay,will remove unuse code.
>
>> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motorcomm/pcs-922x.c
>> new file mode 100644
>> index 0000000000000..74994fd02ec70
>> --- /dev/null
>> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c
>> @@ -0,0 +1,304 @@
> [ ... ]
>
>> +	case PHY_INTERFACE_MODE_USXGMII:
>> +		res = yt921x_intif_read(priv, addr, YT922X_PCS_LINK_CTRL,
>> +					&link_ctrl);
>> +		if (res)
>> +			goto err;
>> +		state->link = FIELD_GET(YT922X_PCS_LINK_STATUS, link_ctrl);
>> +		state->an_complete = FIELD_GET(YT922X_PCS_AN_COMPLETE,
>> +					       link_ctrl);
>> +		res = yt921x_intif_read(priv, addr, MII_LPA, &lp);
>> +		if (res)
>> +			goto err;
>> +		if (state->link)
>> +			phylink_decode_usxgmii_word(state, lp);
>> +		break;
> [Severity: Medium]
> Can yt922x_pcs_get_state() report a USXGMII link up at 10 Mbps
> half-duplex before in-band autonegotiation finishes?
>
> phylink_decode_usxgmii_word() does not check MDIO_USXGMII_LINK and
> decodes a zero MII_LPA word as SPEED_10 and DUPLEX_HALF while leaving
> state->link set.  If YT922X_PCS_LINK_STATUS is polled high while
> YT922X_PCS_AN_COMPLETE is still 0, phylink_resolve() brings the link up
> immediately and will not re-invoke phylink_link_up() once state->link
> stays true, leaving the MAC stuck at 10 Mbps half-duplex.
>
> [ ... ]
The next version will add a check for auto negotiation completion.
>
>> +	mutex_lock(&priv->reg_lock);
> [ ... ]
>
>> +	addr = yt922x_sds_phyaddr_get
>> +		(priv, port, YT922X_PHY_REG_TYPE_MII);
>> +	if (addr < 0)
>> +		return addr;
> [Severity: Low]
> Does this error return leave priv->reg_lock held?
>
> Although currently unreachable because the earlier
> yt922x_sds_phyaddr_get() checks the same serdes_mask before locking,
> returning directly here bypasses mutex_unlock(&priv->reg_lock) and
> creates a latent deadlock if yt922x_sds_phyaddr_get() later validates
> reg_type.  Setting res = addr and jumping to err (or resolving the MII
> address before locking) keeps the lock balanced.
will fix in next patch.
>
> [1] https://lore.kernel.org/r/20261110232653.2437215-1-kuba@kernel.org
>
