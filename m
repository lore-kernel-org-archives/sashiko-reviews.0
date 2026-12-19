Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659173;
	b=kPzl7wOtNzXlGK/EuM402FVz5lhUIOU3QQryrAmKK5QUrJlr3LK0tGz0rGPvDJ3iMS1B
	 dkwGNQaw7cloMIh4k4hv7F5A2vQ7g/2WVGt9oKpc7DB4xVoaTXXVXZpWge1jXFQthrfya
	 MohrDH25FylQ5cZ2RFmPWDAYSF99qK3yVaPOPAcZ+3aRYL+uCeZ5sqc1dVp4rFOsKBZLL
	 T7fz5efQk/hxuSsPn6qlp05Wa+MokVVvD0JQAKImsmsLoyMugngIZsE82pIfmfu0q3uVt
	 XOkmBw8GnZqh0vmcOpy7esPDi8aivC8Ig4rGKHTjfYcGupncOfJ+XXErDjGmWQXwT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659173;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=V0OGeVID0y7HA66OOPUfhUOe6g7RGXZhxflBt2jLy1k=;
	b=gqSCZ/bCzHSOtT9DDJ2vHSly7korbieS3+7vIdY15g1LShm1Wk/XidF/4FMp0MSCNzXu
	 ByS5vZgfo8Xa6WOM2NlvuzxuOdA+ZUo+NRPJl0iLykDJ0qMmleNYcDTpRXWsMCHRTIbtS
	 GwO5zuv43lPZBCjKpvF9auib6+LdcEwqRLLzhDLmYxwy+BSEQjq3uroE/tFNwHKLCdlLy
	 3atDjQZwCTkaSyEhIpRZoTITcr/Vhyd+ZiJtBMU01PvJucd/dbVSavZnav2jHizKoVK3I
	 a20vwf8xG7Ul+Mo/XO+wE4OlSfVvIPt/vhLqMHYwUHZ/Sn6WglphHVLDqF7dhhQoDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7xz.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47A6606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7xz.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680b0717916so2744345d50.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:46:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659172; x=1798263972;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0OGeVID0y7HA66OOPUfhUOe6g7RGXZhxflBt2jLy1k=;
        b=TtrQwihXAHQUrXeQeh2r5dh7HLKePfKCeKuDPoUQH7stYaypi7m/UWgDPDmwUF4emh
         Hp0CauU5Yiz5+8i0SuTfnebfbW9hSuA0FxHvdyvWVtniA2JQcR5FngdY9+u0fPZkQvFA
         LeEiMGxkcxjz+epowbqQ/2s1f/wg/YSxo27Epf1VhTpsBGPCe4gbn0b3EcVOGjucsc3K
         dCaFNRshHgnN6E3wmIT/TbemIZ1zsTPDAq0KOreEwcG20Fur1xC0MzGfAOpHOewIApd/
         hZIlMMkwen0G5qHxX3oCEZ47NblK1sT+tbV7/EnRQj4P0MJFQvqjk+ujKrYKy2dcf+qQ
         7wBg==
X-Gm-Message-State: AB4q+uG1Tm7sMmrgSQz39+Uw3im31DRUehzjQuMgcqL/gkCEJ94cK7r6
	Gc5h+WgmYisHqZk7mAeRqpgOoykCJEiOc9kmRBn6c5yYKzTfOtgHvn/wOf7OH5EF
X-Gm-Gg: AZFdTZfnpdqhv0QSXbwWDyLtAxlOtg+mvoi637FrDoDipjqwQV2vtDZxLfE08UGXYiw
	AMcnqwJrATWrclpb7FXHrAXYT8Z8OPO70SyWT39xxm025RH0Q0KlpRKTja7Z/55wF2EYKngm9ux
	7nMyMazpf+EAXFYBJkXI+JPGzXNb4uAw0L53DsxO+MN59UM2Tv7+BFVPTOfu3zFgaUfPX4rNC9p
	ZGvYU1wIZtw1hjqqdQHdvtyZgSQs7fW5I5wf988rd1jGT6gx+xkj5Q9nb4Uy3+8uWeh6CpYoz2Y
	4ykax9aDCuC6ZydGWVTuBKJa+vcPv7SQeV+HHQDKGKdoMxaUK9xte4jzk0CBT3liPO3uytQ3vgQ
	IpU3Ua/oTIbtaezzJSia3bDSE/+OQZjhWEzg8Xn9r0TlJTne7HOK6KqxAEzLQTmzFl2xYduM+Ll
	vv7dv6Cm1ZNT62s4rJdKXlZ2EZWiuKKvuCiRnw74mK1LjoHjoe+3k5pMVPUiS6baS13t/GtxHLu
	KW+H7Fw4FC/ol4OR/8GeETAofy3cNahQLwIthc3FSZt2jkKF17se0ndWm7NBVF4B6Ezvtf+IAs0
	T5ihMLJOjFGXJI2JvwVOtYL6BQwATFAC9+AH2fKaqMg0ebwm+qAmWcE0HTZcn4LrGaNnTZQfnHz
	zid5dFjl22zDPrS65roNkPO3heEaqYk9s
X-Received: by 2002:a05:690e:1908:b0:67d:ea17:7b42 with SMTP id 956f58d0204a3-681da761009mr153378d50.25.1797659171690;
        Fri, 18 Dec 2026 21:46:11 -0800 (PST)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com. [74.125.224.45])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm281448d50.15.2026.12.18.21.46.11
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 21:46:11 -0800 (PST)
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680b0717916so2744338d50.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:46:11 -0800 (PST)
X-Received: by 2002:a05:690e:43d7:b0:67b:d69b:24a6 with SMTP id
 956f58d0204a3-681da66611fmr89279d50.15.1797659171077; Fri, 18 Dec 2026
 21:46:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev> <sashiko-outbox-279044@kernel.org>
In-Reply-To: <sashiko-outbox-279044@kernel.org>
From: Sihyeon Park <me@7xz.dev>
Date: Sat, 19 Dec 2026 14:45:58 +0900
X-Gmail-Original-Message-ID: <CAD6jxUcS3r68HBAkfz-vrKh_QKascJw+2eYt1rLNXK8SHCHpVQ@mail.gmail.com>
X-Gm-Features: Aa3M54ofiXar26Z9vjrIOeH_Lz4ucxau2mUSaExw6q0adNbW81F1uOFgwmIVH88
Message-ID: <CAD6jxUcS3r68HBAkfz-vrKh_QKascJw+2eYt1rLNXK8SHCHpVQ@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Thanks. Both look right.

The Medium one comes with this patch, since I/O queues now look at
ctrl->host_key. The next version will run nvmet_setup_auth() before
the controller is added to subsys->ctrls.

The Critical one is not new: AUTH_Send and AUTH_Receive are already
accepted on I/O queues, and the DH-HMAC-CHAP state they use lives on
the controller with only a per-queue lock. This patch makes I/O queue
authentication the normal path again, so that needs fixing first. I
will look at keeping the negotiated hash per queue and serializing the
key setup per controller, unless the maintainers prefer another way.
