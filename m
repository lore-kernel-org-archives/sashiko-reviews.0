Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348765;
	b=DM4AvkBWGfBDNMunmNLzPPM06OYUOGdtNmc8xXeCHwolJ7fFH5rpRD7GHGMghQbOb5mO
	 Tz/MS3wd1GGZ4OaNRCPaBL4h+ivqFLk+7PcUM6MRTgJt5GfF7wpkFvGsTJCa3SWLk2W3x
	 oiryQilZXAdNn06QQ5uZOcuQx9A5RAlHqwjFDAWnMFt8V6itfKN0hyMHfYPUDdQL2IA5v
	 AB2w3vjCVdRk3QQ6+Cdq0qIJxuqUVmzx/eQXYic9H81uI7d2RiiKqsQAIUkRdMLGOFRop
	 +y8Qtv/pa23tXJhdLK/QKImA3WhpDQrRij7ttq0na0aKMSzUvYBMoFLRimrm851a2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
	b=AYTC/mURrAno3ntrfRhvkmhLLIag0p3H/enndJGGeQhgA+C1KfJvJglE6y4/4QTfxtqH
	 8re38c5o7IeRY8uK5v/sMHadBRLtV00iZKhOr4aPp1quSMAC0GR/ncNONWx17/+AtFs0K
	 Qrxba4iU7NjFCgXW12+tLOhoEPWhpoXHF4SLIqPfzXaqvHGvJ22hV2FXlaqpzOBWTAP38
	 e4tkQZ4nlLC+lO8dzk+0r6nqZbkn0O8nUc+xZOSjItSeC03PM0NhTLQqLo1A9dbL6B8hM
	 WX+pQVgdQD683Dssv4k1CZ7vWlQCuRXm1KafMNi8Mti82M9fAOKzoK0jkzFLSMCaBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IfdfdRSL;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5497606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5497606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IfdfdRSL
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f11330e550so5893925ad.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348764; x=1797953564; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
        b=IfdfdRSLcscrNVbLagv/WmEmU39J4iVGN9MSEIx5btZMTGJ4LgzeLXs6lv4IRk4/49
         87oKOzIBTAPD4UDLduIe+s/o3yZjLTvtXBOSQkzyL2KuG2VX/EFAO0g9lFi1SIr7VMU0
         4v/vPKUGS/F5MXhecYiahy7P5BDFCZS0VFwr4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348764; x=1797953564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
        b=to5WV2BaBrBhp+bYCYeqHMbHWAnPCjh4zcleUbL6PhmKCiimxdgRf9pMHjP+RU8MuP
         HCmlZonaYAhgxITm0cZk9DNTJxZKpOnzOwZqD8iMeam4nlL39uxwSJX5lHeL52QvaRji
         x7oyE6LyTm3xzF1b3h08cvv5kXdV3Z+ntsvFCXHb7ZzBRUpVHChzDi6qBHOylvoANzSX
         +SqZU8d3kJHYQ3HJ2S2trl9X9h4hriI5Fz+YjwKXvzrU1LQjJhlOecp+4DN1XFMop6qI
         iBFkTgwi/6AWW/Bi8BJImaw/nicUNZoeS8W08vRalvV1RbNab3Zu+tIE5KHJmvqb16kS
         JwoA==
X-Gm-Message-State: AB4q+uEpWjmfpjbicnfeRbKjNOfWELNXLI7Y233lXwBDfHtm0O52Fcoz
	f0QlSUt/NtUqEMrNnlYUwy+1n9mNtphQUt7Lu9o1/npwuMw4MEnDLAqh5cJx3twkjCsLEiSD40Q
	u5V7w9w==
X-Gm-Gg: AZFdTZdZJOM9QR4S6fLPII/zx/6c6S48pocUPZxTMwY1GV1sFVCs64lwZorzx+ofxOY
	/ewaYlOffFYDARkVmEGDw025YKg4TRq/OAj2lyuFZGKX+kbQP7WLu4ccVa+E0i465r7uquYAZyz
	wmG7sesuG8wrHDTC5A0YQ1n105lBK7ifX2KOMOM6hUljbkcffHcFwjYgy0aFZ5QUxaaPfNAuEsX
	bTvEerHgffNKB/we/9X40FnGVn5Kbn87avn//yfZhFp9p98tJW+3TA+hHDh3eR/tAWbNcw6Zaye
	eZDzr4xffGxTUum/tJkdM5lAIPYDXTDIB59H3t0ehF+NMNmKiNoZBJsJH6QS/p9hkxUiW+8rF5f
	hyW+jxXyENn9TeZgxMz9xEvA5XcahC2uQDg1hFC+raKMtpPY8QnL023VMC27rd82RO/WKFlkVUh
	6IqTEBDdlab8N2nMTzm49/ODxydjW5bzYy9CJ+7r2xHOaaWld73Qjs9015fxO4GDucPVoVx1EBT
	JuuNO2kQdqd85wN11N8RaiTO9ivRQQ0jUulsD9tX8QIbfl7ACCgTWoJXw7iOvYpkXdt8WBZDv9W
	cmWyEDNON6HdiQE0qqJw0Hbpy9weEJ96+saNacV3+d7zqs9jTPLQbYx5i5NARZ76Tw==
X-Received: by 2002:a17:903:3c4f:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f5047ea590mr26077835ad.54.1797348763966;
        Tue, 15 Dec 2026 07:32:43 -0800 (PST)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com. [74.125.82.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm23039385ad.74.2026.12.15.07.32.43
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:32:43 -0800 (PST)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so902632c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:32:43 -0800 (PST)
X-Received: by 2002:a05:7022:b184:20b0:1a4:4194:fc04 with SMTP id
 a92af1059eb24-1b783bfad75mr2276435c88.28.1797348762320; Tue, 15 Dec 2026
 07:32:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
 <20261215-usb-common-v1-2-b8cf586ae8a2@chromium.org> <sashiko-outbox-270951@kernel.org>
In-Reply-To: <sashiko-outbox-270951@kernel.org>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 15 Dec 2026 16:32:29 +0100
X-Gmail-Original-Message-ID: <CANiDSCuzoSSq9q5Kk-CyWjgxhWoKjUp+eHqzVaAPXbDH7oy4=w@mail.gmail.com>
X-Gm-Features: Aa3M54pzBt7tTH6x5vX4P6itGAhlvH9kLXsaw0_VxNypDM2GuuOoJcvsn_Mb8xo
Message-ID: <CANiDSCuzoSSq9q5Kk-CyWjgxhWoKjUp+eHqzVaAPXbDH7oy4=w@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: common: move remaining OF helpers from common.c
 into of.c
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 15 Dec 2026 at 16:27, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] usb: common: moved OF helpers dropped from kernel-doc in usb.rst
> --
>
> commit 2200675333d01e7b84fd0bb795f5499cb78c76d5
> Author: Ricardo Ribalda <ribalda@chromium.org>
>
> usb: common: move remaining OF helpers from common.c into of.c
>
> This commit moves the remaining CONFIG_OF helper functions from
> drivers/usb/common/common.c into drivers/usb/common/of.c and narrows
> of.c's SPDX license identifier to GPL-2.0.
>
> > diff --git a/drivers/usb/common/of.c b/drivers/usb/common/of.c
> > index 1ab134f45d673..73f4ec5c09ce7 100644
> > --- a/drivers/usb/common/of.c
> > +++ b/drivers/usb/common/of.c
>
> [ ... ]
>
> > @@ -41,3 +44,153 @@ enum usb_phy_interface of_usb_get_phy_mode(struct d=
evice_node *np)
> >       return USBPHY_INTERFACE_MODE_UNKNOWN;
> >  }
> >  EXPORT_SYMBOL_GPL(of_usb_get_phy_mode);
> > +
> > +/**
> > + * of_usb_get_dr_mode_by_phy - Get dual role mode for the controller d=
evice
> > + * which is associated with the given phy device_node
> > + * @np:      Pointer to the given phy device_node
> > + * @arg0: phandle args[0] for phy's with #phy-cells >=3D 1, or -1 for
> > + *        phys which do not have phy-cells
> > + *
> > + * In dts a usb controller associates with phy devices.  The function =
gets
> > + * the string from property 'dr_mode' of the controller associated wit=
h the
> > + * given phy device node, and returns the corresponding enum usb_dr_mo=
de.
> > + */
> > +enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int=
 arg0)
>
> [Severity: Low]
> Does moving of_usb_get_dr_mode_by_phy(), of_usb_host_tpl_support(),
> of_usb_update_otg_caps(), and usb_of_get_companion_dev() drop them from
> the generated USB Driver API documentation?

Will address this in v2 if MAINTAINERS decide to move fwd with this
patch (instead of only picking 1/2)

Thanks


>
> Documentation/driver-api/usb/usb.rst only extracts exported kernel-doc
> from drivers/usb/common/common.c and does not reference
> drivers/usb/common/of.c.  Adding a matching kernel-doc directive for
> drivers/usb/common/of.c in usb.rst would keep these APIs documented.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-usb-comm=
on-v1-0-b8cf586ae8a2@chromium.org?part=3D2



--=20
Ricardo Ribalda
