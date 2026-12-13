Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206052;
	b=d3iuVYrabFkqoXYkjyEMMliUsBf2M45xoQrk0vhNQzgmAv4t9K88Sp93dEn+In2qGPLy
	 +3GOxEG9p6ec98/H741xwGE9gAL6qpw7ZmCX/bnBAlYIsv6KsDD7MfZfDCwr5TRQ7ypAw
	 pnVuuuAJhJ2ihtxm0kXV79T2HgjisYmRGdudwgbvZYFnoSpb/0VGTVcSLFzyBOdd5twK0
	 +qgUqUwb1QX0HV8wlcPdoVvp9sLKBYBsAR5Zhrx3PIzqAzqGGUKhYp+k3Qny4L0RKLHDQ
	 KKy3keEny3BLwu4duc6ysvHpnqu5mn12O9pbsVyd8faebcrcne6E9vSjh1AFHgPOajA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J0J+1mJbQGPFBKTPwhUY9xNhILqoOXFN1kUjiM1+aGA=;
	b=vQsmZQk3iTAQt3fHrmOIMlo5TH8ZImvHOfDuFnLdPrqbqaFEA6nwHS0NG/TyIM90CTmY
	 6Q+wwfZwWX/MBiiNM6A+RaTZuZtKXDwEay0gOlNaOkOEwS2Q+iH0OmGooYf5BHPru28pJ
	 CGz6sxlwzkBzXwXHPlrU2Zl8WD2YUHZIgPx6eRgMOUNnEpiIY7A1aMNIrLyUjDXGLA4Zt
	 gNQ/Y0PFL+FP02m+QVy/gXK7VHApzCEERvXln+g5hyONM0b9r1m6bTWrBOPlx9lQRNFlh
	 ye4pjWNV9bBXV8LyIuFDxUYV63NFCbxPnjsbSailMxwp5oph72k3E8D4E57Cx3nqbnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+H+zYOW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9444606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 23:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9444606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+H+zYOW
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dabd38cdfso2389920d50.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206051; cv=none;
        d=google.com; s=arc-20260327;
        b=CIIjF92ab1S9ne5bE4kaH864oJz3qWipF8+aRqFF8lLu18n0HLe2fmfpHtHrVwab/P
         UHZ9bGz3ZKmhdDPBRnZfU6xiqh+v51RmHHY7NW4K8RJjmq3mKxXcueT+8UvdF+rqYaDK
         A9UBBV2CohABlIzhRsB4xy2IaCcvvYlWzt93oCAa4WTkmkc3KFpQsLLOkPLA/1CmxCQ/
         YrQyZW9oPSOny8vWQJA/UDPFT8q6MIWUR2j17GwRJmiymEdBRYMQF+AblrL+fIk99VIx
         gfCtZ8hyFz007MKC8FZ6nr0QETONYzdLe6HIAWgWqNC3JxWEoShwQd0EylYj/QzLZAWV
         M9lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=J0J+1mJbQGPFBKTPwhUY9xNhILqoOXFN1kUjiM1+aGA=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=oNZze7Hg1he2ZIaqwUqvWFuDAkTtoCGdG/eESELiN8BZ7f6gZXMENJjQ743yD5MK9C
         ElpnJrLmCsyWTBIZsfs2cyR6eBwdThI/Z2lItG9Iwqk83FfLZDfLsDYNMN4ON7mA2CKl
         hGWxZIiI0moPeG7p476sgIRwlUGtOVETftko3tq/nimy/49Xkl9ePfQM/VuT6HTxRRFO
         /mg69Ap5049Ucok4t/wgiaR0UpPUjLExzLhPqIKMgfal9iqtZOPsvVhl7uiCZ1XmI9Xa
         eHCVSu2EJPWEk4QV0Hnp65BLaYYPZDK69cmY0khBf95N5+/2zoYWaKRQxY8xfnIil0Ph
         uv+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206051; x=1797810851; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0J+1mJbQGPFBKTPwhUY9xNhILqoOXFN1kUjiM1+aGA=;
        b=P+H+zYOWAwmcFb3Gl3l+7TZdDJMToUNeWIg2HWs7wifnKoe5MCoUqNOBumN0CEF2i2
         n4oktyfO6j4pRrZIlCxDSSyiog79YUFlKd88knlnhSihxE9Pk+IMcnQDNhZrfnSNp6oP
         YOIr3ob91QMjvbVOq9JD7DwgnomVOoTsqJ6xpJ4PUy6qEpTQGBuZVKDDaOxCVtZ+ZrEQ
         V21LDdIMDDapIminlNjEXm2Mr12Pk5yvaMI9C/MY16QJdDl57pNuOMyAfLV4z6vOnXQ2
         aAKMy36XBe8PqEHeV8QXKqKwEdKn2XvKJhCnaITlj8qnpYYkhgw6ofb0C8HaQTBJNvyi
         C5Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206051; x=1797810851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0J+1mJbQGPFBKTPwhUY9xNhILqoOXFN1kUjiM1+aGA=;
        b=VRkce5MQ0YkxwtZjoz3WGcI3SIW3emkkk/SM/saBagO/C0arIZuig/5RqdOHUdKAKn
         Ec6SV4fsq+vaR3hR20WUGpjsYg5xNgqvG7ZndsJyS96BJd43DWpU9nMYeofmzQEETifn
         ATH4MGBiSpu/sXic65tSO7G6aQflwYFE62LdelTVUZvSat7xebpHH55DAtg6F7OQRD/E
         vjCH7NjZnT8ETxQw5KJRElpqLEZ0jORgaeGC20o6LqKGGk67El1dwI+bngALjOqI/2Cu
         7UewZ+DXO1evz9pDjLN5Z4qxFOvnm6IM/8nAfIxEW6eJ/I46B3+OqVA23A/oxV9MEo2W
         nVOg==
X-Gm-Message-State: AB4q+uGFlr1YtyXTe7kty2MB8eBp+j4BbQsU5WOUfKpkLCMmtedDcrM0
	DURazb66DcXgTxZiu8IJ1y62HyBu3NsZ2LZ3Quk4CDK9dzNTthlYWwjcf0GQzXDde29IN1BteuQ
	vvVfSNPKkuNwPQ1X0rrAh2+wLPWRj63bwTPPv
X-Gm-Gg: AZFdTZco9QOGAmoqEMONeTqHvhPTZuOgI52j8lKFBNMJKRFVdaAQnug/5CIjKhOrG4m
	Mj3R5wddD+3TZJMuPs32BcbMhEWAy2MywK9YI3/Ukus/kagMvZRS3MjF15X4yXlR/C7r5CFrsBS
	f/zMu66IbP915k3KMn9TRTruzjlvyyT5GJBs71t9ea5mAy3+ydylv12tlvbphB35U2P8rWv3Bpy
	H26q2Z9ns7kV52IR8ef3LR+wj8QvkcWVX8cEBE7hOEzM3WY390FfnV/9Hw8PVcCFU1g2hYrOisE
	RLcJH/7KVdy8TecNBaz1ObzeM1Pbo5PeHRrN7sM2cnlBm8TCrVJLhC3qVI0BcNu0YBRmYuc50dP
	ucKfMFtBkmMOQ2BNwdFFp8ZdU1/QkujkhGLiakkbuUlLIF+gRLE76tKnTXBFKTCVEedaG/5ojPR
	BkwQ0xHduz8hWS96LFFwHQbv73qWx7NIztKsMoYtNTABnorNSEdrMISJBCmcPjxDY+wB5rbulZr
	oiQU7H3NU5LBuhe7owzh3roZQCcwsMHcNy8Ifji5g==
X-Received: by 2002:a05:690e:4007:b0:67d:ba3f:a9a6 with SMTP id
 956f58d0204a3-680644a6098mr1979602d50.21.1797206050626; Sun, 13 Dec 2026
 15:54:10 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 00:54:09 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267302@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-8-a2e0513944e9@gmail.com> <sashiko-outbox-267302@kernel.org>
Date: Mon, 14 Dec 2026 00:54:09 +0100
X-Gm-Features: Aa3M54q2OtaObg130OYM5y2QVA_3oitYG_Sd7VgHXCGqVeEJVJXetxEbZou43tU
Message-ID: <CAKb52UR4U-CO9DqPX4aPUz8A3tNZ6hvnfaf8tB_itF0Xrtijeg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Why does mt7620_phylink_mac_link_up() ignore tx_pause and rx_pause
> when mt753x_phylink_get_caps() advertises MAC_ASYM_PAUSE and
> MAC_SYM_PAUSE?

In v4 the switch polled the PHY and controlled the MAC. On a
WE826-T2 (MT7620A rev 2 ECO 6), cycling the peer link generated two
interrupts in that mode. Forcing the MAC up let me set RX pause
independently, but a six-second outage then produced no interrupt
and Linux still reported carrier.

In v5 phylib polls the PHYs and the common MT753x phylink callbacks
program the MAC. Carrier now follows a peer link cycle. Removing
the MT7620 IRQ handler also removes the mask update race and that
path for queuing work after phy_stop(). I haven't reproduced a UAF.

I checked the effect on traffic in both directions. At 100 Mb/s a
unicast PAUSE frame for 24576 quanta raised the peak ping RTT to
about 125 ms with RX pause enabled. It stayed below 1 ms with RX
pause disabled. Sending 14 Mb/s of UDP towards a 10 Mb/s egress
port set TX_PAUSE_EVENT on the ingress MAC only with TX pause on.
The ingress counter recorded 1175 drops with TX pause off and zero
in both runs with it on. The external switch still dropped packets
under overload.

> Does mt7620_setup() also need to set LOCAL_EN in MT753X_AGC after
> resetting the switch?

No. With LOCAL_EN set, the senders saw all 24 of their broadcast
ARP requests reflected back, even without a mirror rule. The
external bridge relearned their MACs on the wrong port and
forwarding broke. With LOCAL_EN clear I saw no reflections.

V5 explicitly clears the bit. A matchall mirred rule with skip_sw
returned EOPNOTSUPP for a mirror back to the source port. A rule
using a different monitor port installed successfully.

I also reproduced the missing tagger configuration. V5 selects
NET_DSA_TAG_MTK in the common driver and NET_DSA_TAG_MTK_OOB in
the MMIO frontend. It rejects any active role for port 5 and
requires both LPI callbacks for EEE. The EEE query on this board
returned EOPNOTSUPP.

The driver now acquires the EPHY reset at probe and releases the
internal MDIO bus on setup failure or DSA teardown. The MT7620 bus
has no Clause 45 callbacks. I didn't see a registration failure
with the required mdio child in place.

V5 reads each packed MIB register once per sample. While user ports
are open it polls the CPU port every 20 ms, since the 16-bit packet
counters can wrap in about 44 ms. It samples active user ports on
every tenth poll, stops on last close and cancels work synchronously
at shutdown. User ports expose six private counters via ethtool.
The CPU port keeps all 13, which are distinct from the FE counters.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-8-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:23 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [Medium] net: dsa: mt7530: imply weakens mandatory tagger dependencies
>   in Kconfig
> - [Medium] net: dsa: mt7530: unconditional dsa_supports_eee() breaks EEE
>   reporting
> - [Medium] net: dsa: mt7530: mt7620_setup() omits LOCAL_EN in MT753X_AGC
> - [Medium] net: dsa: mt7530: mt7620_phylink_mac_link_up() ignores pause
>   settings
> - [Medium] net: dsa: mt7530: bus->read_c45 set on C22-only MT7620 fails
>   MDIO scan
> - [Medium] net: dsa: mt7530: unbalanced devm resources in mt7620_setup()
>   and mdio
> - [Medium] net: dsa: mt7530: mt7988_shutdown() leaves MT7620 stats_work
>   running
> - [Medium] net: dsa: mt7530: mt7620_link_irq() triggers PHY work while
>   PHY_HALTED
> - [Medium] net: dsa: mt7530: unlocked ISR/IMR reads race in
>   mt7620_link_irq()
> - [Medium] net: dsa: mt7530: wasteful 50 Hz polling and reads in
>   mt7620_mib_update()
> - [Low] net: dsa: mt7530: MT7620 ethtool -S duplicates standard
>   rtnl_link_stats64
> - [Low] net: dsa: mt7530: mt7620_setup() allows CPU or DSA roles on port
>   5
> --
>
> commit 3b430240dad7de201a5aada97ac31f24b2157035
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: dsa: mt7530: add the MT7620 integrated switch
>
> This commit adds support for the memory-mapped MT7620 integrated switch t=
o
> the mt7530 DSA driver, including its 16-entry VID-mapped VLAN table,
> software-extended MIB counters, MAC-managed PHY link interrupt, and fixed
> MAC configuration.
>
> Link: https://github.com/openwrt/openwrt/pull/24493
>
> > diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> > index 5af8bc1a4dce3..e21145b03da31 100644
> > --- a/drivers/net/dsa/Kconfig
> > +++ b/drivers/net/dsa/Kconfig
> > @@ -30,8 +30,9 @@ source "drivers/net/dsa/lantiq/Kconfig"
> >
> >  config NET_DSA_MT7530
> >  	tristate "MediaTek MT7530 and MT7531 Ethernet switch support"
> > -	select NET_DSA_TAG_MTK
> >  	select REGMAP_IRQ
> > +	imply NET_DSA_TAG_MTK
> > +	imply NET_DSA_TAG_MTK_OOB
> >  	imply NET_DSA_MT7530_MDIO
> >  	imply NET_DSA_MT7530_MMIO
> >  	help
>
> [Severity: Medium]
> Should NET_DSA_TAG_MTK and NET_DSA_TAG_MTK_OOB stay selected rather than
> implied?
>
> Replacing select with imply allows configurations where NET_DSA_MT7530=3D=
y
> while the required tagger is disabled or built as a module, causing
> dsa_register_switch() to fail at runtime.  net/dsa/Kconfig states that
> drivers must select the appropriate tagging formats, and this dependency
> relaxation is also not mentioned in the commit message.
>
> > diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> > index 4fab10e89f0fc..c0aa0aacdc824 100644
> > --- a/drivers/net/dsa/mt7530.c
> > +++ b/drivers/net/dsa/mt7530.c
>
> [ ... ]
>
> > @@ -52,6 +53,142 @@ static struct mt753x_pcs *pcs_to_mt753x_pcs(struct =
phylink_pcs *pcs)
> >  	return container_of(pcs, struct mt753x_pcs, pcs);
> >  }
> >
>
> [ ... ]
>
> > +static void mt7620_mib_update(struct mt7530_priv *priv)
> > +{
> > +	u32 raw[MT7530_NUM_PORTS][ARRAY_SIZE(mt7620_mib)];
> > +	unsigned long ports =3D BIT(6);
> > +	int port, i;
> > +
> > +	if (++priv->mib_port_intervals =3D=3D MT7620_MIB_PORT_INTERVALS) {
> > +		ports =3D GENMASK(MT7530_NUM_PORTS - 1, 0);
> > +		priv->mib_port_intervals =3D 0;
> > +	}
> > +
> > +	for_each_set_bit(port, &ports, MT7530_NUM_PORTS) {
> > +		for (i =3D 0; i < ARRAY_SIZE(mt7620_mib); i++) {
> > +			const struct mt7620_mib_desc *m =3D &mt7620_mib[i];
> > +			u32 val;
> > +
> > +			regmap_read(priv->regmap, 0x4000 + port * 0x100 +
> > +				    m->offset, &val);
> > +			raw[port][i] =3D (val >> m->shift) & m->mask;
> > +		}
> > +	}
>
> [Severity: Medium]
> Can mt7620_mib_update() avoid polling unsupported and disabled ports and
> reading packed registers twice?
>
> With always_poll set and poll_interval_ms at 20, this work item runs at
> 50 Hz from probe onward even when no user ports are enabled, preventing
> idle sleep on the single-core MIPS SoC.  Every 10th tick it also polls
> unsupported port 5 and any disabled ports.
>
> In addition, mt7620_mib[] packs two 16-bit counters into each of offsets
> 0x10, 0x20, 0x2c, and 0x30, so iterating per entry issues 13 regmap_read(=
)
> calls per port (each taking an irqsave spinlock in regmap-mmio) instead o=
f
> 9, adding 320 redundant locked MMIO reads per second.
>
> [ ... ]
>
> > +static irqreturn_t mt7620_link_irq(int irq, void *data)
> > +{
> > +	struct mt7530_priv *priv =3D data;
> > +	struct phy_device *phydev;
> > +	u32 status, mask;
> > +	int port;
> > +
> > +	regmap_read(priv->regmap, MT7620_ISR, &status);
> > +	regmap_read(priv->regmap, MT7620_IMR, &mask);
> > +	status &=3D GENMASK(4, 0) & ~mask;
> > +	if (!status)
> > +		return IRQ_NONE;
> > +	regmap_write(priv->regmap, MT7620_ISR, status);
> > +
> > +	for (port =3D 0; port < MT7530_NUM_PHYS; port++) {
> > +		phydev =3D mdiobus_get_phy(priv->internal_mdio, port);
> > +		if ((status & BIT(port)) && phydev)
> > +			phy_mac_interrupt(phydev);
> > +	}
> > +
> > +	return IRQ_HANDLED;
> > +}
>
> [Severity: Medium]
> Can reading MT7620_ISR before MT7620_IMR without a lock shared with
> mt7620_port_irq_enable() lose a fresh link interrupt?
>
> If port p is closed with a stale bit set in MT7620_ISR while another port
> triggers mt7620_link_irq():
>
> CPU0 (mt7620_link_irq)            CPU1 (mt7620_port_irq_enable)
> regmap_read(MT7620_ISR, &status)
>   /* includes stale BIT(p) */
>                                   regmap_write(MT7620_ISR, BIT(p))
>                                   regmap_clear_bits(MT7620_IMR, BIT(p))
> regmap_read(MT7620_IMR, &mask)
>   /* BIT(p) is now unmasked */
> regmap_write(MT7620_ISR, status)  <-- clears fresh event on port p
> phy_mac_interrupt(phydev_p)       <-- spurious interrupt before start
>
> Because MT7620_ISR is write-1-to-clear and the port uses PHY_MAC_INTERRUP=
T
> without polling, clearing a newly latched event on port p can drop a link
> transition.  Serializing MT7620_ISR and MT7620_IMR accesses under a share=
d
> lock and reading MT7620_IMR first avoids pairing stale status with newly
> unmasked bits.
>
> [ ... ]
>
> > @@ -688,6 +825,9 @@ mt753x_phy_read_c45(struct mii_bus *bus, int port, =
int devad, int regnum)
> >  {
> >  	struct mt7530_priv *priv =3D bus->priv;
> >
> > +	if (!priv->info->phy_read_c45)
> > +		return -EOPNOTSUPP;
> > +
> >  	return priv->info->phy_read_c45(priv, port, devad, regnum);
> >  }
> >
> > @@ -705,9 +845,40 @@ mt753x_phy_write_c45(struct mii_bus *bus, int port=
, int devad, int regnum,
> >  {
> >  	struct mt7530_priv *priv =3D bus->priv;
> >
> > +	if (!priv->info->phy_write_c45)
> > +		return -EOPNOTSUPP;
> > +
> >  	return priv->info->phy_write_c45(priv, port, devad, regnum, val);
> >  }
>
> [Severity: Medium]
> Will returning -EOPNOTSUPP here abort MDIO bus registration if Clause 45
> scanning runs on MT7620?
>
> mt7530_register_mdio() unconditionally assigns bus->read_c45 and
> bus->write_c45 even though mt753x_table[ID_MT7620] leaves phy_read_c45 an=
d
> phy_write_c45 NULL.  When __mdiobus_register() invokes
> mdiobus_scan_bus_c45() (for example when no mdio DT child node is present
> and an unmasked address does not answer C22), get_phy_c45_devs_in_pkg()
> converts -EOPNOTSUPP to -EIO, causing mdiobus_scan_bus_c45() to abort
> registration.  Only setting bus->read_c45 and bus->write_c45 when the
> chip provides those callbacks prevents C45 scanning altogether.
>
> > +static void mt7620_get_ethtool_stats(struct dsa_switch *ds, int port, =
u64 *data)
> > +{
> > +	struct mt7530_priv *priv =3D ds->priv;
> > +	int i;
> > +
> > +	spin_lock_bh(&priv->stats_lock);
> > +	for (i =3D 0; i < priv->info->num_mib_counters; i++)
> > +		data[i] =3D priv->ports[port].mib[i].value;
> > +	spin_unlock_bh(&priv->stats_lock);
> > +}
>
> [Severity: Low]
> Does exporting all 13 entries of mt7620_mib[] via ethtool -S duplicate
> standard statistics already reported by mt7620_get_stats64()?
>
> Counters such as tx_good_packets, tx_bad_packets, tx_bytes, tx_dropped,
> rx_good_packets, rx_bad_packets, and rx_bytes are already exposed through
> rtnl_link_stats64.  ethtool -S should only expose driver-private counters
> that have no standard interface, as mt7530_mib[] does.
>
> [ ... ]
>
> > @@ -1405,6 +1586,22 @@ mt753x_cpu_port_enable(struct dsa_switch *ds, in=
t port)
> >  			   PCR_PORT_VLAN_MASK, MT7530_PORT_FALLBACK_MODE);
> >  }
> >
> > +static void mt7620_port_irq_enable(struct mt7530_priv *priv, int port)
> > +{
> > +	/* The PHY has been attached before the user port is opened. */
> > +	regmap_write(priv->regmap, MT7620_ISR, BIT(port));
> > +	regmap_clear_bits(priv->regmap, MT7620_IMR, BIT(port));
> > +}
> > +
> > +static void mt7620_port_irq_disable(struct mt7530_priv *priv, int port=
)
> > +{
> > +	if (port >=3D MT7530_NUM_PHYS)
> > +		return;
> > +
> > +	regmap_set_bits(priv->regmap, MT7620_IMR, BIT(port));
> > +	synchronize_irq(priv->irq);
> > +}
>
> [Severity: Medium]
> Can mt7620_link_irq() re-queue phydev->state_queue while the PHY is
> PHY_HALTED?
>
> dsa_port_disable_rt() calls phylink_stop() before mt7530_port_disable(),
> so MT7620_IMR stays unmasked while phy_stop() powers down the PHY (which
> itself drops the link and asserts MT7620_ISR) and calls
> phy_stop_machine().  synchronize_irq() waits for mt7620_link_irq(), not
> for the phydev->state_queue work it just scheduled:
>
> CPU0 (port close / unbind)        CPU1 (mt7620_link_irq / kworker)
> dsa_port_disable_rt()
>   phylink_stop() -> phy_stop()
>     phydev->state =3D PHY_HALTED
>     phy_suspend() /* drops link */
>     phy_stop_machine()
>                                   mt7620_link_irq()
>                                     phy_mac_interrupt(phydev)
>                                       mod_delayed_work(&state_queue, 0)
>   mt7530_port_disable()
>     mt7620_port_irq_disable()
>       synchronize_irq(priv->irq)
> dsa_user_destroy()
>   phy_disconnect() /* PHY_HALTED: skips phy_stop() */
>   free_netdev(user_dev)
>                                   phy_state_machine()
>                                     phy_suspend()  <-- use-after-free
>
> Because MT7620 PHYs bind to the dedicated mt7620-ephy driver,
> phy_detach_internal() neither unbinds the driver nor cancels
> phydev->state_queue, allowing phy_state_machine() to outlive
> free_netdev(user_dev) and mutex_destroy(&priv->reg_mutex).  On port
> reopen, the same window (and unmasking IMR before phylink_start()) lets
> phy_state_machine() run phy_suspend() outside phydev->lock after
> phy_start() resumes the PHY, powering the link back down.
>
> [ ... ]
>
> > @@ -3075,6 +3393,44 @@ mt7531_mac_config(struct dsa_switch *ds, int por=
t, unsigned int mode,
> >  	}
> >  }
> >
> > +static void mt7620_phylink_mac_config(struct phylink_config *config,
> > +				      unsigned int mode,
> > +				      const struct phylink_link_state *state)
> > +{
> > +	/* Integrated PHY status is synchronized by the switch's PPSC. */
> > +}
> > +
> > +static void mt7620_phylink_mac_link_down(struct phylink_config *config=
,
> > +					 unsigned int mode,
> > +					 phy_interface_t interface)
> > +{
> > +	struct dsa_port *dp =3D dsa_phylink_to_port(config);
> > +	struct mt7530_priv *priv =3D dp->ds->priv;
> > +
> > +	if (dp->index =3D=3D 6)
> > +		return;
> > +	regmap_clear_bits(priv->regmap, MT753X_PMCR_P(dp->index),
> > +			  PMCR_MAC_TX_EN | PMCR_MAC_RX_EN);
> > +}
> > +
> > +static void mt7620_phylink_mac_link_up(struct phylink_config *config,
> > +				       struct phy_device *phydev,
> > +				       unsigned int mode,
> > +				       phy_interface_t interface,
> > +				       int speed, int duplex,
> > +				       bool tx_pause, bool rx_pause)
> > +{
> > +	struct dsa_port *dp =3D dsa_phylink_to_port(config);
> > +	struct mt7530_priv *priv =3D dp->ds->priv;
> > +
> > +	if (dp->index =3D=3D 6)
> > +		return;
> > +	regmap_write(priv->regmap, MT753X_PMCR_P(dp->index),
> > +		     PMCR_IFG_XMIT(1) | PMCR_MAC_MODE |
> > +		     PMCR_MAC_TX_EN | PMCR_MAC_RX_EN |
> > +		     PMCR_BACKOFF_EN | PMCR_BACKPR_EN);
> > +}
>
> [Severity: Medium]
> Why does mt7620_phylink_mac_link_up() ignore tx_pause and rx_pause when
> mt753x_phylink_get_caps() advertises MAC_ASYM_PAUSE and MAC_SYM_PAUSE?
>
> When userspace configures manual flow control via ethtool -A, phylink
> accepts the settings and reports them as active in ethtool -a, but
> leaving PMCR out of force mode lets PPSC auto-polling keep overriding MAC
> flow control.
>
> [ ... ]
>
> > @@ -3296,6 +3652,122 @@ static const struct phylink_pcs_ops mt7530_pcs_=
ops =3D {
> >  	.pcs_an_restart =3D mt7530_pcs_an_restart,
> >  };
> >
> > +static int mt7620_setup(struct dsa_switch *ds)
> > +{
> > +	struct mt7530_priv *priv =3D ds->priv;
> > +	struct reset_control *rst_ephy;
> > +	int ret, port;
> > +
> > +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> > +		return -EINVAL;
>
> [Severity: Low]
> Should this check !dsa_is_unused_port(ds, 5) instead of
> dsa_is_user_port(ds, 5)?
>
> A device tree describing port 5 as a CPU or DSA port bypasses this check
> even though MT7620 does not support port 5 and mt7620_mac_port_get_caps()
> leaves it with no supported interfaces or capabilities.
>
> [ ... ]
>
> > +		regmap_update_bits(priv->regmap, MT7530_PPBV1_P(port),
> > +				   G0_PORT_VID_MASK, 0);
> > +	}
> > +
> > +	regmap_update_bits(priv->regmap, MT7620_GMACCR,
> > +			   MAX_RX_JUMBO_MASK | MAX_RX_PKT_LEN_MASK,
> > +			   MAX_RX_JUMBO(2) | MAX_RX_PKT_LEN_JUMBO);
>
> [Severity: Medium]
> Does mt7620_setup() also need to set LOCAL_EN in MT753X_AGC after
> resetting the switch?
>
> Both mt7530_setup() and mt7531_setup_common() set LOCAL_EN in MT753X_AGC;
> without it, local-port mirroring (mirroring traffic received on the
> monitor port back out the same port) silently drops frames even though
> mt753x_port_mirror_add() succeeds.
>
> [ ... ]
>
> > @@ -3324,7 +3796,7 @@ mt753x_setup(struct dsa_switch *ds)
> >  	if (ret && priv->irq_domain)
> >  		mt7530_free_mdio_irq(priv);
> >
> > -	if (!ret && priv->bus) {
> > +	if (!ret && (priv->bus || ops->always_poll)) {
> >  		ops->update(priv);
> >  		schedule_delayed_work(&priv->stats_work,
> >  				      msecs_to_jiffies(ops->poll_interval_ms));
>
> [Severity: Medium]
> Will priv->stats_work keep running after mt7988_shutdown() on MT7620?
>
> mt7988_shutdown() only calls dsa_switch_shutdown(), which does not invoke
> ds->ops->teardown(), and device_shutdown() does not run devres cleanup.
> During reboot, poweroff, or kexec, the 20 ms stats_work will continue
> issuing MMIO reads after shutdown completes.
>
> > @@ -3338,13 +3810,20 @@ mt753x_teardown(struct dsa_switch *ds)
> >  {
> >  	struct mt7530_priv *priv =3D ds->priv;
> >
> > -	if (priv->bus)
> > +	if (priv->info->irq_teardown)
> > +		priv->info->irq_teardown(priv);
> > +	if (priv->bus || priv->info->stats_ops->always_poll)
> >  		cancel_delayed_work_sync(&priv->stats_work);
> >  }
>
> [Severity: Medium]
> Should the devm resources acquired in mt7620_setup() and
> mt7620_setup_mdio() be released symmetrically in mt753x_teardown() or
> moved to probe?
>
> mt7620_setup() acquires an exclusive ephy reset control into a local
> variable via devm_reset_control_get_exclusive(), and mt7620_setup_mdio()
> registers the internal MDIO bus, a non-shared IRQ, and a devm action.  If
> ds->ops->setup() is called again after ds->ops->teardown() without device
> unbind (for instance in a multi-switch DSA tree),
> __reset_control_get_internal() hits WARN_ON(!rstc->shared || !shared) and
> returns -EBUSY, and the IRQ/MDIO registrations leak or fail with -EBUSY.
>
> >  static int mt753x_set_mac_eee(struct dsa_switch *ds, int port,
> >  			      struct ethtool_keee *e)
> >  {
> > +	struct mt7530_priv *priv =3D ds->priv;
> > +
> > +	if (!priv->info->phylink_mac_ops->mac_enable_tx_lpi)
> > +		return -EOPNOTSUPP;
> > +
> >  	if (e->tx_lpi_timer > 0xFFF)
> >  		return -EINVAL;
>
> [Severity: Medium]
> Does guarding only mt753x_set_mac_eee() leave ethtool --show-eee
> succeeding on MT7620?
>
> mt7530_switch_ops still sets .support_eee =3D dsa_supports_eee
> unconditionally.  Because mt7620_phylink_mac_ops omits mac_enable_tx_lpi,
> phylink sets mac_supports_eee_ops to false, so phylink_ethtool_get_eee()
> skips its MAC EEE guard and calls phy_ethtool_get_eee(), returning 0
> instead of -EOPNOTSUPP; ethtool --set-eee also returns -ENODEV before
> reaching mt753x_set_mac_eee() if no PHY is attached.  A .support_eee
> callback returning !!priv->info->phylink_mac_ops->mac_enable_tx_lpi
> handles both paths.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D8
