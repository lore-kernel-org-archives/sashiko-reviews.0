Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798270961;
	b=S93bRvyXU5QRV6kdis75CNbXFkhG8tye3BFIVuXb5gnBvOBepZP5yUi1gWelrQoUxh6D
	 6k25p5657VrnP1wnDKw80OcaXNDxThwqatGEU6Q0eUaMayhSAjF/DBijj6ipSycC2bxyA
	 lRXvlD+RneZRnpVeHMsb7iYIw20Uz/Gw0Gk2VMb7vse9NXE9odPEtgl9Y1KWkAqhkV1F5
	 zXyrLQnF8Sp/lanELkrB8FxijeMPtmcVLRH+IixAS3yXSKGzNoJ2oAdjGlX5Zdc4PtG1z
	 TsZMdZuU8HBumKPe1JxeUpYAqSyYD1hpRrYBxpOMEDCEdk6ONQIqxBa5xXG98wifrvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
	b=UW3bR2Etc5v4+fjzYBF23xNg84KRItHuU8iH1G6IJfgJ3CstOlS0oDgMcYkNH0JMu+x8
	 WTxBliSZxP5WbSOIKSXuwqxU6d4Hv1kvZupskpMw+sXZzzdfzxEClJJPgoBO3SGy+kCkt
	 t5m9+fdnaMb7vh+lZ5sizq88By0j8DOB1mNnnsPmyDcJLcVRt8bFAwlZKbeek4uuRY0/a
	 gwlCP+ZjV0LBoks3fqXKhADUW5CafopeXqQiFS/5vQl45UrIhWoMqljIC6EJYhLlrEwc8
	 9v4/5lNlbE7neHOhqM4MyQIEm1HpAYZQqTMjRblqvnJmEx2w+pQq74qIiiqgJ9Gxc5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTu8zZj9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A699606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 07:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A699606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTu8zZj9
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9266a65edb5so7436366d6.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 23:42:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798270960; cv=none;
        d=google.com; s=arc-20260327;
        b=rSPT85DxLhukIkB8cdH2utDyVzLJ32ukmU0Lr7xtNyntbGjySm7/P14Dtbx5QpOvsk
         Gs9T2ClnWSVy3izLnFLa1dlFrcNSrTJU4QbXlyWbMucX8W8NOv1jYO9FPJY43o2mWQHT
         GaP+KhwpYQ3P7nDnXo0E7HhqfklTCqvIoPPe/Z3vsC1WztH+5KTM5HXMJc2aNtlL6P+M
         Yvsy34/J6PStiIyDxobCbjyMynA9mnj+viuJ+G1O0wl1xmXrFDZ+V8YsdzNMVdBldf8g
         UJ8Yomf846dkxgBGKe+/VvM0oXuzd2cwyuLjnMmNEDb1VVDpgeuHeplPmjlpjci7TZnj
         jVqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        fh=4stEu25Jv5tOM++6jfaHImCwCF+ATydLi6++xkBsBO0=;
        b=FKejbNfQHKouMyb3S6NKSILuJNT7tXX3LTnunNFl15oj7UwcHuw/gWjA8Af2QT9zZ8
         ybZMw0JjIxJ2UG1AKIzWBDrj2Odhgd1/BJd8jvkbu+zHcLFyOTNDsz7aPJ51/o+8JVzG
         o+i6IwwGsqxF8jIpy/ACEW/z54Q+VvhHS/5WVUnaN9epQgaIgEitG6zBCPKn26TKeP6S
         AhB6UxPc/d0bEEqFBZLrp6oi7/Z7qrXWpdPf/aUimXTOYlIGGAl3jTTeH9NSDKAT0zzO
         2h+SR9PpbTzP0rK8FtYuB96zrDvRxs8waHHnPSPAKx+c8JCOXN9eFZzBanbENuwBnq4a
         uK2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270960; x=1798875760; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        b=dTu8zZj9WSBXFJRmD7Kkd4QfuWBnKG4c8cKcRf0BCs39B/0KW3wiaaCpTFidtQb/+1
         RdJgF2MjtnzZDfSK9WekHtJsFr4zYa9Hya7lkPTh7gLd+sJRZuepn9p+7o2YXFidCUB6
         /BfP9TMuhXL1Z1CkFaPK1PK8jtqONOoye175sb8s51jq+0bW0+dnCWPL79QQpgpZ30Om
         u5BdVTpHcbE1+tquHrTG5wqOANFxlhr8OvhHySjAm6IJyUfTpjklRPeg7YaNqR9fO6H/
         gxj542rjJ6BEFv1QzEp+zDO9f/sYC/Yp2MZ8KaXwhsIOh8PBpLBapUWbSQWrDoix0P8F
         2NEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270960; x=1798875760;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        b=GPsPg9COBczPVDndOLtXE9dqUUXiZfG1wDxTNC5ZYq4wDt6VaU3ugGK7LgwHI3k8jg
         0l4J+7EXWX6M8I9lxXBUzxFutLuYCZ9ZMoh5vPkIomx/UKQV/ewYyIOeTxjqOrVshnpW
         kObh+5BrAY7ocF4VVcqywCqs+XLuYI8j1ztS/J11VbBKJegYLSmdLSFBYz8YeW34VL+o
         XOM2RUbZmm5UwU5TwQDpx3WX0Kx7KN7vGKzJHov+AJRh51a9QVqvTxM1S41SSZcJsrd4
         grFLBQlr3pQZjEMBgJLPNpCZILiHdHp5KLgxK8PqbD9yDEoMniU5fPKZCseDcZhfbsZ6
         Uy9w==
X-Gm-Message-State: AB4q+uG+f03WcxBhEXOaggElD/qp/lm22uzi5baPbikTJjHSzgHSuvBS
	AaxHdchEEwaDzW2N/8kIw1fSoohBtinffUTmB6MKNcmiDqG+csrTktoCt/2BSIfTrBzAeL//0Ma
	RCeLAbDscpK57c1MsthLDLAKjNN8fQD9FSg2wIiE=
X-Gm-Gg: AZFdTZdS+Qh6LpigaNgDNSn8dvQc2nirbiu7wAic1BC98+EW3Uj98C49oQ/ryaBaRoU
	SNUB8j0ef66Do/CP/CLFcnRT3+IUjcFJR/QgQdXLddHuFzl6HWVzQbC78AUueksemAa1x7Qcyge
	LbFMvDUWhmW6yM1Uw7M4fuHzv0GiRArk178LBJGIlEgJcu5mo4gjMisxMPL7aFOzzbAoBfJKZ/j
	1aquD7cpXBLtzKzpUGBI9wHnoQnE5pfySk+DAgguF86LsReIgffemKNNWRGpn1gyE7c28Pn2moy
	q/O+yUDmTXKySwHejWNgZxP9ul8mtHfmml6iaTcOUIrYtOAui6YvOemoBSioNEa6o6PW0Buh8g5
	IN/E9Ukmd17SMU3QkGCrj9rDvO8XbcXt385cxKg5RDX4AjPiF6g43hLBGdixGqsIFvCL5c762vF
	day+x+eMDPNdfV+d9XFTK/tzXXy4KuocXPneTvYQ==
X-Received: by 2002:a05:6214:509d:b0:921:db80:45e1 with SMTP id
 6a1803df08f44-9249fba21dfmr258095736d6.8.1798270960130; Fri, 25 Dec 2026
 23:42:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-288693@kernel.org>
In-Reply-To: <sashiko-outbox-288693@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 13:12:19 +0530
X-Gm-Features: Aa3M54qZFlzF8bdkajPLzCDLudM2nnUox5A3WytKjuBJUDttlw2LMkNwn9ky1H8
Message-ID: <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, hch@lst.de, sagi@grimberg.me, 
	kch@nvidia.com, kbusch@kernel.org, nilay@linux.ibm.com, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"

> Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?

Yes, it is an unmarked read that can run at the same time as the kill.
I think it is harmless, because both results are handled:

- If the AER sees the reference as live, it is added under ctrl->lock.
  nvmet_sq_kill() calls nvmet_async_events_failall() after the kill, and
  that takes ctrl->lock as well, so the AER is completed there.

- If the AER sees the reference as dying, it is completed directly.

Once nvmet_async_events_failall() has run, a later AER always sees the
dying reference, because both sides take ctrl->lock. The DEAD bit is not
cleared while the request holds its reference.

KCSAN could still report it. If you prefer, I can send a v2 that uses a
flag in struct nvmet_sq, set and checked under ctrl->lock, instead of
percpu_ref_is_dying().

Thanks,
Soumyadip
