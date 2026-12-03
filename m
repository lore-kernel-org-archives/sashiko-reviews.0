Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312363;
	b=UbqYJGTRSuA8ewi0bPAnM/BFi/pnW54nWXK2F/GAd/coL0jbO5FTMXyPEOm9398Iwv54
	 +GXpfdcqJ8P/VxgMk7QoRmzP1CBIEA34FcCPHmhk6zLbrY5XWcg+kP64wH80wju/MGpwb
	 o8D7TDQUsFlZxRi4USmq1uMOmwFIdchbl/9srx/qRi4XmXyKYo8bHQEXQHN+VvF1F5Bmk
	 rhR42Tpbco5qoW+VBS53z67V846V8yLXGtRaCe1vpJ070ZhhM1qz/Vu85Ao3soSnlH2j3
	 VMqpLw2yGReLc3aMGW+XdzuoZpiaQ+z8VE0jDA1uc43D5j70B5db623ev71Jn+X3mZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
	b=NC2+KBx1a0TDQCSARITent24QnIvGCfpaGRHRUsv9Am4iAD4m6utCoEG6LVJvW4tUDs1
	 WlRwGkrU0OP1fQI838J5mS2FhAXXbTyLvPoGtl02SXdZYt/VBQFuns5elLMMXV1FswLdB
	 tsNuXRaItqJiBro2VlCSw/yuCiPyDGPUfc0b9vFwjhK+A6Wopoo9dNEv3zvCnm8cCRZ/v
	 IXdcmRALQtglquOgx2WemoEkfnZmgGmUYNHL29gx94mvXKRU0HTYUxGusTg0k/A/bMM6g
	 20RDFSp4/f32FOGqf+hXH4A4dt61DDRSKGaMzMdgfXSfybiJ1SOCewR/yDMqim6Te+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0xamE7x;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A571606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A571606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0xamE7x
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so368552eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312362; x=1796917162; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
        b=J0xamE7xMBePjXPazVRzKWhz9iO66snIM58T6tp4HQfgd1WMAMe87heTFzPNr9jqux
         XQRiSQscbbnu1ClhojPpAHh3d/cXyKRl7DCz7mMj1KD5YGOcrgARS+9iNTsau+krTkOA
         OCmvdUdqABfTvE7EjSEP561FpAkj1gsfspX9YjY/dkucsXHgTB6Ui1mVw9A/TIxaAEvX
         D/DKsdrtRPke0YqYPqGBeBRfsGPZblRJ9mO4F1sg1p0ERVaX7AtW+Yyi2SsveIiY1wKY
         WMyNj1Ur6arYP9d9y8LETRxJusDiMM379uZCYRStLSsyZMdQdVnbbwzeXSAGlyJzMjHX
         5U6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312362; x=1796917162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
        b=GH3dbM5Gmfk08NrWZUsOjmyZ6MmJKBXK1XPKH5OYd2977paA1prOjadSYx2J5r3jh0
         cXhrpJtFN5XD5fLkN4wvVvo8v5pjpAjlzvZsvGDgh7Uk0PLJq7tp6XdzD6qP7qQhdKDc
         FxKxdjcTiwRez0Vk9d7vuYIC47R+3IpUtFxcKG653vhHkKtCaXyTmNidBXeL2cqGpCDS
         ny+EM5fyvDgnSYI7PQUx4fMpT2t+0hzI+ia8aLARIqXnKaHmajM2qrv3jSn9P+uwDrJE
         qrfWMdiNAR1i9GoUlP/mZy8aFIxteUEYLO+0QAgCoPAAxvmPDZOn5GZl2lNrWXS8np+4
         8FhA==
X-Gm-Message-State: APuU4Z+b7ey593JfcHf1yrRG8zQX1EsF6SQWkpwIcaeuJZ+/L/6RWhWE
	BQirGVpt/1ZM8qjqmTMn+UGZJTGq/KC6tXozXc6IQDcltuGmb/BSSIScbCBeURqp
X-Gm-Gg: AZFdTZctOtMoJky9LgklLQS0Q+XSJRdf5x6/PKs6uIzf+QZBu9yVpc+wDRrML6g9iZn
	+dNoDsleSC2t2Juwmy7fszPE23YUg3+B4biEqw/458QlwsAswrRXdn5xVu8rCvpsmlW7ocIgnvx
	aJuoTWYUZOQMddGsVCTSh8rUVNiv8ZjJ7FHBpzuuY2RdU1qWOU2sWL9DIS5H4Gna1eJVZ+b1bGF
	vwHZebfSHkWnH17RcSTEXFYm582rO5vGGRh+HCEi7xMEBPJl0CDJjNHQAJyZiNRlt6RCAZcUwkj
	j5jtej2p9e6qiRBXtL5w5puWQuMkCXLASkHPQ5EFPoIryrg8sjJAm4ODhE5UuBD5+UnqUUTGvyn
	FvbmWHyo7fpxPMB0HiobeRKDFsOJzVeSQ7cbXWCMdgo0haGFakMTWob4YQ/2FKfmjzvFpbVWn5f
	almmRpkQYexWOC/q/tr+rbPxTZZXXxXA3VSXSLGYtMWO7k/nozZC8dYxzzlFO4mvFjX10g1cHsE
	vEW0sqE8N+DMZM/a0XUbKlV7BxFaYdQpxhbMowmy89cMvH6aamIWVOamBikDN2i9zLxtVNU5BCH
	xpDoIAKNaBbPFqQVxul4SnVtqHVprwvqqo42LXct8ymHh5v8dn8GsmJbDw==
X-Received: by 2002:a05:693c:88d4:10b0:387:4975:eb1a with SMTP id 5a478bee46e88-38749760472mr1082128eec.29.1796312362221;
        Thu, 03 Dec 2026 07:39:22 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm222168563eec.3.2026.12.03.07.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:21 -0800 (PST)
From: joonhoekim <26rote@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Joonhoe Kim <26rote@gmail.com>,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Fri,  4 Dec 2026 00:39:18 +0900
Message-ID: <20261203153918.141-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <sashiko-outbox-248100@kernel.org>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <sashiko-outbox-248100@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Joonhoe Kim <26rote@gmail.com>

On Thu, Dec 03, 2026 at 03:22:31PM +0000, sashiko-bot@kernel.org wrote:
> Does declaring arm,primecell-periphid here without a type or $ref fail
> dt_binding_check?

It does not: dt_binding_check for this schema and dtbs_check for the
Kaanapali boards pass, since the type comes from primecell.yaml. It
does allow the property on qcom,coresight-static-tpdm nodes, though.

> Either tpdm_datasets_setup() should read the dataset bits
> from adev->periphid, or inaccessible TPDM nodes should use status = "fail".

Agreed. v2 will mark the node status = "fail", as shikra.dtsi does for
its DCC TPDM, and drop this patch.
